using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using Microsoft.Data.SqlClient;
using static System.Windows.Forms.VisualStyles.VisualStyleElement;

namespace Bank_System
{
    public partial class Form1 : Form
    {
        SqlConnection cnn;
        public Form1()
        {
            InitializeComponent();
            String connectionString = @" Data Source= DESKTOP-DJAHMTR; initial catalog = Bank System; Integrated security = True; TrustServerCertificate= True ";
            cnn = new SqlConnection(connectionString);
            cnn.Open();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            string commandStr = "SELECT SSN, Address, phone_, name, User_Name_, password FROM customer  ";
            SqlCommand cmd = new SqlCommand(commandStr, cnn);
            SqlDataReader reader = cmd.ExecuteReader();
            DataTable table = new DataTable();
            table.Load(reader);
            dataGridView1.DataSource = table;
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            try
            {
                // Load customer SSN into ComboBox5
                string customerCommandStr1 = "SELECT SSN FROM Customer";
                SqlCommand customerCmd1 = new SqlCommand(customerCommandStr1, cnn);
                SqlDataReader customerReader1 = customerCmd1.ExecuteReader();
                DataTable customerTable1 = new DataTable();
                customerTable1.Load(customerReader1);
                comboBox5.DataSource = customerTable1;
                comboBox5.DisplayMember = "SSN";
                comboBox5.ValueMember = "SSN";
                customerReader1.Close();

                // Load customer SSN and Address into ComboBox1
                string customerCommandStr2 = "SELECT SSN, Address FROM Customer";
                SqlCommand customerCmd2 = new SqlCommand(customerCommandStr2, cnn);
                SqlDataReader customerReader2 = customerCmd2.ExecuteReader();
                DataTable customerTable2 = new DataTable();
                customerTable2.Load(customerReader2);
                comboBox1.DataSource = customerTable2;
                comboBox1.DisplayMember = "SSN";
                comboBox1.ValueMember = "SSN";
                customerReader2.Close();

                // Load branch numbers into ComboBox3
                string branchCommandStr = "SELECT BranchNum FROM branch";
                SqlCommand branchCmd = new SqlCommand(branchCommandStr, cnn);
                SqlDataReader branchReader = branchCmd.ExecuteReader();
                DataTable branchTable = new DataTable();
                branchTable.Load(branchReader);
                comboBox3.DataSource = branchTable;
                comboBox3.DisplayMember = "BranchNum";
                comboBox3.ValueMember = "BranchNum";
                branchReader.Close();

                // Load branch numbers into ComboBox4
                string branchCommandStr1 = "SELECT BranchNum FROM branch";
                SqlCommand branchCmd1 = new SqlCommand(branchCommandStr1, cnn);
                SqlDataReader branchReader1 = branchCmd1.ExecuteReader();
                DataTable branchTable1 = new DataTable();
                branchTable1.Load(branchReader1);
                comboBox4.DataSource = branchTable1;
                comboBox4.DisplayMember = "BranchNum";
                comboBox4.ValueMember = "BranchNum";
                branchReader1.Close();
            }
            catch (SqlException ex)
            {
                MessageBox.Show("Error: " + ex.Message);
            }
        }

        private void button2_Click(object sender, EventArgs e)
        {
            try
            {
                string commandStr = "INSERT INTO customer (SSN, Address, phone_, name, User_Name_, password) VALUES (@SSN, @Address, @phone_, @name, @User_Name_, @password)";
                SqlCommand cmd = new SqlCommand(commandStr, cnn);
                cmd.Parameters.AddWithValue("@SSN", textBox1.Text);
                cmd.Parameters.AddWithValue("@Address", textBox6.Text);
                cmd.Parameters.AddWithValue("@phone_", textBox5.Text);
                cmd.Parameters.AddWithValue("@name", textBox4.Text);
                cmd.Parameters.AddWithValue("@user_name_", textBox3.Text);
                cmd.Parameters.AddWithValue("@password", textBox10.Text);
                cmd.ExecuteNonQuery();
                MessageBox.Show("Adding Done");
            }
            catch (SqlException ex)
            {
                if (ex.Number == 547) // Foreign key violation error number
                {
                    MessageBox.Show("Error: The specified branch number does not exist in the BRANCH table.");
                }
                else
                {
                    MessageBox.Show("Error: " + ex.Message);
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error: " + ex.Message);
            }
        }

        private void label1_Click(object sender, EventArgs e)
        {

        }

        private void label5_Click(object sender, EventArgs e)
        {

        }

        private void label3_Click(object sender, EventArgs e)
        {

        }

        private void label2_Click(object sender, EventArgs e)
        {

        }

        private void label8_Click(object sender, EventArgs e)
        {

        }

        private void linkLabel1_LinkClicked(object sender, LinkLabelLinkClickedEventArgs e)
        {

        }

        private void label8_Click_1(object sender, EventArgs e)
        {

        }

        private void label10_Click(object sender, EventArgs e)
        {

        }

        private void label13_Click(object sender, EventArgs e)
        {

        }

        private void button4_Click(object sender, EventArgs e)
        {

        }

        private void label4_Click(object sender, EventArgs e)
        {

        }

        private void dataGridView2_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {

        }

        private void label18_Click(object sender, EventArgs e)
        {

        }

        private void label15_Click(object sender, EventArgs e)
        {
        }

        private void label16_Click(object sender, EventArgs e)
        {
        }

        private void label17_Click(object sender, EventArgs e)
        {
        }

        private void button6_Click(object sender, EventArgs e)
        {
            try
            {
                string commandStr = "INSERT INTO Branch (Address, BranchNum, Code, AID ) VALUES (@Address, @BranchNum, @Code, @AID)";
                SqlCommand cmd = new SqlCommand(commandStr, cnn);
                cmd.Parameters.AddWithValue("@Address", textBox11.Text);
                cmd.Parameters.AddWithValue("@BranchNum", textBox7.Text);
                cmd.Parameters.AddWithValue("@Code", textBox8.Text);
                cmd.Parameters.AddWithValue("@AID", textBox12.Text);
                cmd.ExecuteNonQuery();
                MessageBox.Show("Adding Done");
            }
            catch (SqlException ex)
            {
                if (ex.Number == 547) // Foreign key violation error number
                {
                    MessageBox.Show("Error: The specified branch number does not exist in the BRANCH table.");
                }
                else
                {
                    MessageBox.Show("Error: " + ex.Message);
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error: " + ex.Message);
            }
        }

        private void textBox11_TextChanged(object sender, EventArgs e)
        {
        }

        private void textBox7_TextChanged(object sender, EventArgs e)
        {
        }

        private void textBox8_TextChanged(object sender, EventArgs e)
        {
        }

        private void textBox9_TextChanged(object sender, EventArgs e)
        {
        }

        private void textBox10_TextChanged(object sender, EventArgs e)
        {
        }

        private void label14_Click(object sender, EventArgs e)
        {
        }

        private void button5_Click(object sender, EventArgs e)
        {
            string commandStr = "SELECT b.Address, b.BranchNum, b.Code, b.AID, Bank.Name " +
                               "FROM Branch b " +
                               "INNER JOIN Bank ON b.AID = Bank.AID";
            SqlCommand cmd = new SqlCommand(commandStr, cnn);
            SqlDataReader reader = cmd.ExecuteReader();
            DataTable table = new DataTable();
            table.Load(reader);
            dataGridView2.DataSource = table;
        }

        private void label13_Click_1(object sender, EventArgs e)
        {

        }

        private void label16_Click_1(object sender, EventArgs e)
        {

        }

        private void label19_Click(object sender, EventArgs e)
        {

        }

        private void button7_Click(object sender, EventArgs e)
        {
            String commandStr = "update Branch set code = '" + textBox9.Text.ToString() + "' where BrunchNum = '" + comboBox3.SelectedValue + "'   ";
            SqlCommand cmd = new SqlCommand(commandStr, cnn);
            cmd.ExecuteNonQuery();
            MessageBox.Show("Update Done!");
        }

        private void button8_Click(object sender, EventArgs e)
        {
            String commandStr = "delete from Branch where BranchNum= '" + comboBox4.SelectedValue + "'";
            SqlCommand cmd = new SqlCommand(commandStr, cnn);
            cmd.ExecuteNonQuery();
            MessageBox.Show("Delete Done");
        }

        private void button3_Click(object sender, EventArgs e)
        {
            String commandStr = "update customer set Address = '" + textBox2.Text.ToString() + "' where SSN = " + Convert.ToInt32(comboBox1.SelectedValue);
            SqlCommand cmd = new SqlCommand(commandStr, cnn);
            cmd.ExecuteNonQuery();
            MessageBox.Show("Update Done!");
        }

        private void button9_Click(object sender, EventArgs e)
        {
            String commandStr = "delete from customer where SSN= '" + comboBox5.SelectedValue + "'";
            SqlCommand cmd = new SqlCommand(commandStr, cnn);
            cmd.ExecuteNonQuery();
            MessageBox.Show("Delete Done");
        }

        private void label21_Click(object sender, EventArgs e)
        {

        }

        private void comboBox1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        private void comboBox5_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        private void comboBox3_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        private void label11_Click(object sender, EventArgs e)
        {

        }

        private void comboBox4_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}