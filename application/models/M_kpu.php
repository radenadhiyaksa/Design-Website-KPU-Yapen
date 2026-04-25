<?php 
class M_kpu extends CI_Model{

	function get_all_kpu(){
		$hsl=$this->db->query("SELECT * FROM tbl_kpu");
		return $hsl;
	}

	function simpan_kpu($jabatan,$nama,$jenkel,$tmp_lahir,$tgl_lahir,$photo){
		$hsl=$this->db->query("INSERT INTO tbl_kpu (kpu_jabatan,kpu_nama,kpu_jenkel,kpu_tmp_lahir,kpu_tgl_lahir,kpu_photo) VALUES ('$jabatan','$nama','$jenkel','$tmp_lahir','$tgl_lahir','$photo')");
		return $hsl;
	}
	function simpan_kpu_tanpa_img($jabatan,$nama,$jenkel,$tmp_lahir,$tgl_lahir){
		$hsl=$this->db->query("INSERT INTO tbl_kpu (kpu_jabatan,kpu_nama,kpu_jenkel,kpu_tmp_lahir,kpu_tgl_lahir) VALUES ('$jabatan','$nama','$jenkel','$tmp_lahir','$tgl_lahir')");
		return $hsl;
	}

	function update_kpu($kode,$jabatan,$nama,$jenkel,$tmp_lahir,$tgl_lahir,$photo){
		$hsl=$this->db->query("UPDATE tbl_kpu SET kpu_jabatan='$jabatan',kpu_nama='$nama',kpu_jenkel='$jenkel',kpu_tmp_lahir='$tmp_lahir',kpu_tgl_lahir='$tgl_lahir',kpu_photo='$photo' WHERE kpu_id='$kode'");
		return $hsl;
	}
	function update_kpu_tanpa_img($kode,$jabatan,$nama,$jenkel,$tmp_lahir,$tgl_lahir){
		$hsl=$this->db->query("UPDATE tbl_kpu SET kpu_jabatan='$jabatan',kpu_nama='$nama',kpu_jenkel='$jenkel',kpu_tmp_lahir='$tmp_lahir',kpu_tgl_lahir='$tgl_lahir' WHERE kpu_id='$kode'");
		return $hsl;
	}
	function hapus_kpu($kode){
		$hsl=$this->db->query("DELETE FROM tbl_kpu WHERE kpu_id='$kode'");
		return $hsl;
	}

	//front-end
	function kpu(){
		$hsl=$this->db->query("SELECT * FROM tbl_kpu");
		return $hsl;
	}
	function kpu_perpage($offset,$limit){
		$hsl=$this->db->query("SELECT * FROM tbl_kpu limit $offset,$limit");
		return $hsl;
	}

}