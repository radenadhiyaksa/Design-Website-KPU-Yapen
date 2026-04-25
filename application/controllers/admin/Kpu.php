<?php
class Kpu extends CI_Controller{
	function __construct(){
		parent::__construct();
		if($this->session->userdata('masuk') !=TRUE){
            $url=base_url('administrator');
            redirect($url);
        };
		$this->load->model('m_kpu');
		$this->load->model('m_pengguna');
		$this->load->library('upload');
	}


	function index(){
		$x['data']=$this->m_kpu->get_all_kpu();
		$this->load->view('admin/v_kpu',$x);
	}
	
	function simpan_kpu(){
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
							$jabatan=strip_tags($this->input->post('xjabatan'));
							$nama=strip_tags($this->input->post('xnama'));
							$jenkel=strip_tags($this->input->post('xjenkel'));
							$tmp_lahir=strip_tags($this->input->post('xtmp_lahir'));
							$tgl_lahir=strip_tags($this->input->post('xtgl_lahir'));

							$this->m_kpu->simpan_kpu($jabatan,$nama,$jenkel,$tmp_lahir,$tgl_lahir,$photo);
							echo $this->session->set_flashdata('msg','success');
							redirect('admin/kpu');
					}else{
	                    echo $this->session->set_flashdata('msg','warning');
	                    redirect('admin/kpu');
	                }
	                 
	            }else{
	            	$jabatan=strip_tags($this->input->post('xjabatan'));
					$nama=strip_tags($this->input->post('xnama'));
					$jenkel=strip_tags($this->input->post('xjenkel'));
					$tmp_lahir=strip_tags($this->input->post('xtmp_lahir'));
					$tgl_lahir=strip_tags($this->input->post('xtgl_lahir'));

					$this->m_kpu->simpan_kpu_tanpa_img($jabatan,$nama,$jenkel,$tmp_lahir,$tgl_lahir);
					echo $this->session->set_flashdata('msg','success');
					redirect('admin/kpu');
				}
				
	}
	
	function update_kpu(){
				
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
							$jabatan=strip_tags($this->input->post('xjabatan'));
							$nama=strip_tags($this->input->post('xnama'));
							$jenkel=strip_tags($this->input->post('xjenkel'));
							$tmp_lahir=strip_tags($this->input->post('xtmp_lahir'));
							$tgl_lahir=strip_tags($this->input->post('xtgl_lahir'));

							$this->m_kpu->update_kpu($kode,$jabatan,$nama,$jenkel,$tmp_lahir,$tgl_lahir,$photo);
							echo $this->session->set_flashdata('msg','info');
							redirect('admin/kpu');
	                    
	                }else{
	                    echo $this->session->set_flashdata('msg','warning');
	                    redirect('admin/kpu');
	                }
	                
	            }else{
							$kode=$this->input->post('kode');
							$jabatan=strip_tags($this->input->post('xjabatan'));
							$nama=strip_tags($this->input->post('xnama'));
							$jenkel=strip_tags($this->input->post('xjenkel'));
							$tmp_lahir=strip_tags($this->input->post('xtmp_lahir'));
							$tgl_lahir=strip_tags($this->input->post('xtgl_lahir'));
							
							$this->m_kpu->update_kpu_tanpa_img($kode,$jabatan,$nama,$jenkel,$tmp_lahir,$tgl_lahir);
							echo $this->session->set_flashdata('msg','info');
							redirect('admin/kpu');
	            } 

	}

	function hapus_kpu(){
		$kode=$this->input->post('kode');
		$gambar=$this->input->post('gambar');
		$path='./assets/images/'.$gambar;
		unlink($path);
		$this->m_kpu->hapus_kpu($kode);
		echo $this->session->set_flashdata('msg','success-hapus');
		redirect('admin/kpu');
	}

}