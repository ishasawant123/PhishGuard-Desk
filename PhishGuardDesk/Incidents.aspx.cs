using System;
using System.Configuration;
using System.Data;
using System.Web.Caching;
using MySql.Data.MySqlClient;

namespace PhishGuardDesk
{
    public partial class Incidents : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["PhishDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadCases();
        }

        private void LoadCases()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                MySqlDataAdapter da = new MySqlDataAdapter("SELECT * FROM student", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvIncidents.DataSource = dt;
                gvIncidents.DataBind();
                fvCase.DataSource = dt;
                fvCase.DataBind();
            }
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                MySqlCommand cmd = new MySqlCommand("INSERT INTO student VALUES (@id, @name, @course)", con);
                cmd.Parameters.AddWithValue("@id", Convert.ToInt32(txtID.Text));
                cmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@course", txtCourse.Text.Trim());
                con.Open();
                cmd.ExecuteNonQuery();
            }
            Cache.Remove("IncidentCache");
            lblStatus.Text = "Inserted via Connected ADO.NET.";
            LoadCases();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                MySqlDataAdapter da = new MySqlDataAdapter("SELECT * FROM student", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dt.PrimaryKey = new DataColumn[] { dt.Columns["ID"] };

                DataRow dr = dt.Rows.Find(Convert.ToInt32(txtID.Text));
                if (dr != null)
                {
                    dr["StudentName"] = txtName.Text.Trim();
                    dr["Course"] = txtCourse.Text.Trim();
                    MySqlCommandBuilder cb = new MySqlCommandBuilder(da);
                    da.Update(dt);
                    Cache.Remove("IncidentCache");
                    lblStatus.Text = "Updated via Disconnected ADO.NET.";
                }
                else
                {
                    lblStatus.Text = "Case ID not found.";
                }
            }
            LoadCases();
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                MySqlCommand cmd = new MySqlCommand("DELETE FROM student WHERE ID=@id", con);
                cmd.Parameters.AddWithValue("@id", Convert.ToInt32(txtID.Text));
                con.Open();
                cmd.ExecuteNonQuery();
            }
            Cache.Remove("IncidentCache");
            lblStatus.Text = "Deleted record.";
            LoadCases();
        }

        protected void btnCache_Click(object sender, EventArgs e)
        {
            DataTable dt;
            if (Cache["IncidentCache"] == null)
            {
                using (MySqlConnection con = new MySqlConnection(cs))
                {
                    MySqlDataAdapter da = new MySqlDataAdapter("SELECT * FROM student", con);
                    dt = new DataTable();
                    da.Fill(dt);
                }
                Cache.Insert("IncidentCache", dt, null, DateTime.Now.AddSeconds(30), Cache.NoSlidingExpiration);
                lblStatus.Text = "Fetched from MySQL & cached for 30s.";
            }
            else
            {
                dt = (DataTable)Cache["IncidentCache"];
                lblStatus.Text = "Retrieved from DataCache!";
            }
            gvIncidents.DataSource = dt;
            gvIncidents.DataBind();
        }
    }
}