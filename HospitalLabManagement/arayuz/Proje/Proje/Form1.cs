using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Data.SqlClient;

namespace Proje
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        SqlConnection baglanti=new SqlConnection("Data Source=ARZU\\SQLEXPRESS;Initial Catalog=lab_takip;Integrated Security=True");

        private void button4_Click(object sender, EventArgs e)
        {
            baglanti.Open();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            string kayit = "INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (@hastaID,@adi,@soyadi,@TCkimlikno,@dogumtarihi,@cinsiyet,@telefon,@email)";
            SqlCommand komut = new SqlCommand(kayit, baglanti);

            komut.Parameters.AddWithValue("@hastaID",textBox8.Text);
            komut.Parameters.AddWithValue("@adi", textBox1.Text);
            komut.Parameters.AddWithValue("@soyadi", textBox2.Text);
            komut.Parameters.AddWithValue("@TCkimlikno", textBox3.Text);
            komut.Parameters.AddWithValue("@dogumtarihi", textBox4.Text);
            komut.Parameters.AddWithValue("@cinsiyet", textBox5.Text);
            komut.Parameters.AddWithValue("@telefon", textBox6.Text);
            komut.Parameters.AddWithValue("@email", textBox7.Text);

            komut.ExecuteNonQuery();
            MessageBox.Show("Kayıt Eklendi");
        }

        private void button2_Click(object sender, EventArgs e)
        {
            string getir = "SELECT * FROM hastalar";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad=new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;


        }

        private void button3_Click(object sender, EventArgs e)
        {
            string getir = "SELECT * FROM doktorlar";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;

        }

        private void button5_Click(object sender, EventArgs e)
        {
            string getir = "SELECT * FROM sonuclar";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button6_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.doktorID=1; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button7_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.doktorID=2; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;

        }

        private void button8_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.doktorID=3; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button9_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.doktorID=4; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button10_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.doktorID=5; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button11_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.referansdegeri,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.testID=1; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;

        }

        private void button12_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.referansdegeri,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.testID=2; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button13_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.referansdegeri,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.testID=3; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button14_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.referansdegeri,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.testID=4; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button15_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.referansdegeri,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.testID=5; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button16_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.referansdegeri,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.testID=6; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button17_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.referansdegeri,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.testID=7; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button18_Click(object sender, EventArgs e)
        {
            string getir = "SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.referansdegeri,sonuclar.sonucdegeri FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID WHERE  sonuclar.testID=8; ";
            SqlCommand komut = new SqlCommand(getir, baglanti);

            SqlDataAdapter ad = new SqlDataAdapter(komut);
            DataTable dt = new DataTable();
            ad.Fill(dt);
            dataGridView1.DataSource = dt;
        }
    }
}

