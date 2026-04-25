<?php 
class M_sekretariat extends CI_Model{

	function get_all_sekretariat(){
		$hsl=$this->db->query("SELECT tbl_sekretariat.*,pangkat_nama FROM tbl_sekretariat JOIN tbl_pangkat ON sekretariat_pangkat_id=pangkat_id");
		return $hsl;
	}

	function simpan_sekretariat($nip,$nama,$jenkel,$jabatan,$pangkat,$photo){
		$hsl=$this->db->query("INSERT INTO tbl_sekretariat (sekretariat_nip,sekretariat_nama,sekretariat_jenkel,sekretariat_jabatan,sekretariat_pangkat_id,sekretariat_photo) VALUES ('$nip','$nama','$jenkel','$jabatan','$pangkat','$photo')");
		return $hsl;
	}
	function simpan_sekretariat_tanpa_img($nip,$nama,$jenkel,$jabatan,$pangkat){
		$hsl=$this->db->query("INSERT INTO tbl_sekretariat (sekretariat_nip,sekretariat_nama,sekretariat_jenkel,sekretariat_jabatan,sekretariat_pangkat_id) VALUES ('$nip','$nama','$jenkel','$jabatan','$pangkat')");
		return $hsl;
	}

	function update_sekretariat($kode,$nip,$nama,$jenkel,$jabatan,$pangkat,$photo){
		$hsl=$this->db->query("UPDATE tbl_sekretariat SET sekretariat_nip='$nip',sekretariat_nama='$nama',sekretariat_jenkel='$jenkel',sekretariat_jabatan='$jabatan',sekretariat_pangkat_id='$pangkat',sekretariat_photo='$photo' WHERE sekretariat_id='$kode'");
		return $hsl;
	}
	function update_sekretariat_tanpa_img($kode,$nip,$nama,$jenkel,$jabatan,$pangkat){
		$hsl=$this->db->query("UPDATE tbl_sekretariat SET sekretariat_nip='$nip',sekretariat_nama='$nama',sekretariat_jenkel='$jenkel',sekretariat_jabatan='$jabatan',sekretariat_pangkat_id='$pangkat' WHERE sekretariat_id='$kode'");
		return $hsl;
	}
	function hapus_sekretariat($kode){
		$hsl=$this->db->query("DELETE FROM tbl_sekretariat WHERE sekretariat_id='$kode'");
		return $hsl;
	}

	function sekretariat(){
		$hsl=$this->db->query("SELECT tbl_sekretariat.*,pangkat_nama FROM tbl_sekretariat JOIN tbl_pangkat ON sekretariat_pangkat_id=pangkat_id");
		return $hsl;
	}
	function sekretariat_perpage($offset,$limit){
		$hsl=$this->db->query("SELECT tbl_sekretariat.*,pangkat_nama FROM tbl_sekretariat JOIN tbl_pangkat ON sekretariat_pangkat_id=pangkat_id limit $offset,$limit");
		return $hsl;
	}

}