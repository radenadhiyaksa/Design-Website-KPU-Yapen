<?php
class Sekretariat extends CI_Controller{
	function __construct(){
		parent::__construct();
		if($this->session->userdata('masuk') !=TRUE){
            $url=base_url('administrator');
            redirect($url);
        };
		$this->load->model('m_sekretariat');
		$this->load->model('m_pengguna');
		$this->load->model('m_pangkat');
		$this->load->library('upload');
	}


	function index(){
		$x['pangkat']=$this->m_pangkat->get_all_kelas();
		$x['data']=$this->m_sekretariat->get_all_sekretariat();
		$this->load->view('admin/v_sekretariat',$x);
	}
	
	function simpan_sekretariat(){
				$config['upload_path'] = './assets/images/'; //path folder
	            $config['allowed_types'] = 'gif|jpg|png|jpeg|bmp'; //type yang dapat diakses bisa anda sesuaikan
	            $config['encrypt_name'] = TRUE; //nama yang terupload nantinya

	            $this->upload->initialize($config);
	            if(!empty($_FILES['filefoto']['name']))
	            {
	                if ($this->upload->do_upload('filefoto'))
	                {
	                        $gbr = $this->upload->data();
	                        //Compress Image
	                        $config['image_library']='gd2';
	                        $config['source_image']='./assets/images/'.$gbr['file_name'];
	                        $config['create_thumb']= FALSE;
	                        $config['maintain_ratio']= FALSE;
	                        $config['quality']= '60%';
	                        $config['width']= 300;
	                        $config['height']= 300;
	                        $config['new_image']= './assets/images/'.$gbr['file_name'];
	                        $this->load->library('image_lib', $config);
	                        $this->image_lib->resize();

	                        $photo=$gbr['file_name'];
							$nip=strip_tags($this->input->post('xnip'));
							$nama=strip_tags($this->input->post('xnama'));
							$jenkel=strip_tags($this->input->post('xjenkel'));
							$jabatan=strip_tags($this->input->post('xjabatan'));
							$pangkat=strip_tags($this->input->post('xpangkat'));

							$this->m_sekretariat->simpan_sekretariat($nip,$nama,$jenkel,$jabatan,$pangkat,$photo);
							echo $this->session->set_flashdata('msg','success');
							redirect('admin/sekretariat');
					}else{
	                    echo $this->session->set_flashdata('msg','warning');
	                    redirect('admin/sekretariat');
	                }
	                 
	            }else{
	            	$nip=strip_tags($this->input->post('xnip'));
					$nama=strip_tags($this->input->post('xnama'));
					$jenkel=strip_tags($this->input->post('xjenkel'));
					$pangkat=strip_tags($this->input->post('xpangkat'));
					$jabatan=strip_tags($this->input->post('xjabatan'));

					$this->m_sekretariat->simpan_sekretariat_tanpa_img($nip,$nama,$jenkel,$jabatan,$pangkat);
					echo $this->session->set_flashdata('msg','success');
					redirect('admin/sekretariat');
				}
				
	}
	
	function update_sekretariat(){
				
	            $config['upload_path'] = './assets/images/'; //path folder
	            $config['allowed_types'] = 'gif|jpg|png|jpeg|bmp'; //type yang dapat diakses bisa anda sesuaikan
	            $config['encrypt_name'] = TRUE; //nama yang terupload nantinya

	            $this->upload->initialize($config);
	            if(!empty($_FILES['filefoto']['name']))
	            {
	                if ($this->upload->do_upload('filefoto'))
	                {
	                        $gbr = $this->upload->data();
	                        //Compress Image
	                        $config['image_library']='gd2';
	                        $config['source_image']='./assets/images/'.$gbr['file_name'];
	                        $config['create_thumb']= FALSE;
	                        $config['maintain_ratio']= FALSE;
	                        $config['quality']= '60%';
	                        $config['width']= 300;
	                        $config['height']= 300;
	                        $config['new_image']= './assets/images/'.$gbr['file_name'];
	                        $this->load->library('image_lib', $config);
	                        $this->image_lib->resize();
	                        $gambar=$this->input->post('gambar');
							$path='./assets/images/'.$gambar;
							unlink($path);

	                        $photo=$gbr['file_name'];
	                        $kode=$this->input->post('kode');
							$nip=strip_tags($this->input->post('xnip'));
							$nama=strip_tags($this->input->post('xnama'));
							$jenkel=strip_tags($this->input->post('xjenkel'));
							$jabatan=strip_tags($this->input->post('xjabatan'));
							$pangkat=strip_tags($this->input->post('xpangkat'));

							$this->m_sekretariat->update_sekretariat($kode,$nip,$nama,$jenkel,$jabatan,$pangkat,$photo);
							echo $this->session->set_flashdata('msg','info');
							redirect('admin/sekretariat');
	                    
	                }else{
	                    echo $this->session->set_flashdata('msg','warning');
	                    redirect('admin/sekretariat');
	                }
	                
	            }else{
							$kode=$this->input->post('kode');
							$nip=strip_tags($this->input->post('xnip'));
							$nama=strip_tags($this->input->post('xnama'));
							$jenkel=strip_tags($this->input->post('xjenkel'));
							$jabatan=strip_tags($this->input->post('xjabatan'));
							$pangkat=strip_tags($this->input->post('xpangkat'));

							$this->m_sekretariat->update_sekretariat_tanpa_img($kode,$nip,$nama,$jenkel,$jabatan,$pangkat);
							echo $this->session->set_flashdata('msg','info');
							redirect('admin/sekretariat');
	            } 

	}

	function hapus_sekretariat(){
		$kode=$this->input->post('kode');
		$gambar=$this->input->post('gambar');
		$path='./assets/images/'.$gambar;
		unlink($path);
		$this->m_sekretariat->hapus_sekretariat($kode);
		echo $this->session->set_flashdata('msg','success-hapus');
		redirect('admin/sekretariat');
	}

}