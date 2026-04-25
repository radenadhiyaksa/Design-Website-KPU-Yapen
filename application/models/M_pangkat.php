<?php
class M_pangkat extends CI_Model{

	function get_all_kelas(){
		$hsl=$this->db->query("SELECT * FROM tbl_pangkat");
		return $hsl;
	}

}