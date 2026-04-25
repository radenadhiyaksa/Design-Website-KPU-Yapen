<!DOCTYPE html>
<html lang="en">

<head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Pengumuman</title>
    <link rel="shorcut icon" href="<?php echo base_url().'/theme/images/apk.png'?>">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="<?php echo base_url().'/theme/css/bootstrap.min.css'?>">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Lora:400,700" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="<?php echo base_url().'/theme/css/font-awesome.min.css'?>">
    <!-- Simple Line Font -->
    <link rel="stylesheet" href="<?php echo base_url().'/theme/css/simple-line-icons.css'?>">
    <!-- Calendar Css -->
    <link rel="stylesheet" href="<?php echo base_url().'/theme/css/fullcalendar.min.css'?>" />
    <!-- Owl Carousel -->
    <link rel="stylesheet" href="<?php echo base_url().'/theme/css/owl.carousel.min.css'?>">
    <!-- Main CSS -->
    <link href="<?php echo base_url().'/theme/css/style.css'?>" rel="stylesheet">
</head>

<body>
  <!--============================= HEADER =============================-->
  <div class="header-topbar">
      <div class="container">
          <div class="row">
              <div class="col-xs-6 col-sm-8 col-md-9">
                  <div class="header-top_address">
                      <div class="header-top_list">
                          <span class="icon-phone"></span>(0983) 34104
                      </div>
                      <div class="header-top_list">
                          <span class="icon-envelope-open"></span>kpud.kepyapen@gmail.com
                      </div>
                      <div class="header-top_list">
                          <span class="icon-location-pin"></span>Jl. Maluku - Serui 98211
                      </div>
                  </div>
                  <div class="header-top_login2">
                      <a href="<?php echo site_url('contact');?>">Hubungi Kami</a>
                  </div>
              </div>
              <div class="col-xs-6 col-sm-4 col-md-3">
                  <div class="header-top_login mr-sm-3">
                      <a href="<?php echo site_url('contact');?>">Hubungi Kami</a>
                  </div>
              </div>
          </div>
      </div>
  </div>
  <div data-toggle="affix" style="border-bottom:solid 1px #f2f2f2;">
      <div class="container nav-menu2">
          <div class="row">
              <div class="col-md-12">
                  <nav class="navbar navbar2 navbar-toggleable-md navbar-light bg-faded">
                      <button class="navbar-toggler navbar-toggler2 navbar-toggler-right" type="button" data-toggle="collapse" data-target="#navbarNavDropdown">
                          <span class="icon-menu"></span>
                      </button>
                      <a href="<?php echo site_url('');?>" class="navbar-brand nav-brand2"><img class="img img-responsive" width="50px;" src="<?php echo base_url().'theme/images/apk.png'?>"> KPU Kabupaten Kepulauan Yapen</a>
                      <div class="collapse navbar-collapse justify-content-end" id="navbarNavDropdown">
                          <ul class="navbar-nav">
                              <li class="nav-item">
                                  <a class="nav-link" href="<?php echo site_url('');?>">Beranda</a>
                              </li>
                              <li class="nav-item">
                                  <a class="nav-link" href="<?php echo site_url('about');?>">Profil</a>
                              </li>
                              <li class="nav-item">
                                  <a class="nav-link" href="https://kepyapenkabppid.kpu.go.id/">PPID</a>
                              </li>
                             
                                <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdownMenuLink" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Struktur Organisasi</a>
                                <div class="dropdown-menu" aria-labelledby="navbarDropdownMenuLink">
                                <a class="dropdown-item" href="<?php echo site_url('kpu');?>">Pimpinan</a>
                                <a class="dropdown-item" href="<?php echo site_url('sekretariat');?>">Sekretariat</a>
                                </li>

                                <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" id="navbarDropdownMenuLink" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Info</a>
                                <div class="dropdown-menu" aria-labelledby="navbarDropdownMenuLink">
                                <a class="dropdown-item" href="<?php echo site_url('blog'); ?>">Berita</a>
                                <a class="dropdown-item" href="<?php echo site_url('pengumuman');?>">Pengumuman</a>
                                <a class="dropdown-item" href="<?php echo site_url('agenda');?>">Agenda</a>
                                </li>

                              <li class="nav-item">
                                  <a class="nav-link" href="<?php echo site_url('download');?>">Download</a>
                              </li>
                              <li class="nav-item">
                                  <a class="nav-link" href="<?php echo site_url('galeri');?>">Gallery</a>
                              </li>
                              <li class="nav-item">
                                <a class="nav-link" href="<?php echo site_url('contact');?>">Kontak</a>
                              </li>
                        </ul>
                  </div>
                </nav>
              </div>
            </div>
          </div>
        </div>
    <section>
</section>
<!--//END HEADER -->
<!--============================= EVENTS =============================-->
<section class="events">
    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <h2 class="event-title">Pengumuman</h2>
            </div>
            <div class="col-md-8">
                <!-- Nav tabs -->
                <ul class="nav nav-tabs" role="tablist">
                    <li class="nav-item nav-tab1">
                        <a class="nav-link tab-list active" data-toggle="tab" href="#upcoming-events" role="tab">Pengumuman Terbaru </a>
                    </li>

                </ul>
            </div>
        </div>
        <br>
        <div class="row">
            <!-- Tab panes -->
            <div class="tab-content">
                <div class="tab-pane active" id="upcoming-events" role="tabpanel">
                  <?php foreach($data->result() as $row):?>
                    <div class="col-md-12">
                        <div class="row">
                            <div class="col-md-2">
                                <div class="event-date">
                                    <h4><?php echo date("d", strtotime($row->pengumuman_tanggal));?></h4> <span><?php echo date("M Y", strtotime($row->pengumuman_tanggal));?></span>
                                </div>
                                <span class="event-time"><?php echo date("H:i", strtotime($row->pengumuman_tanggal)).' WIT';?></span>
                            </div>
                            <div class="col-md-10">
                                <div class="event-heading">
                                    <h3><?php echo $row->pengumuman_judul;?></h3>
                                    <p><?php echo $row->pengumuman_deskripsi;?></p>
                                </div>
                          </div>
                      </div>
                      <hr class="event-underline">
                  </div>
                <?php endforeach;?>

      <div class="col-md-12 text-center">
        <?php echo $page;?>
    </div>
</div>

</div>
</div>
</div>
</section>
<!--//END EVENTS -->
<!--============================= FOOTER =============================-->
<footer>
    <div class="container">
                <div class="row">
                <div class="col-md-3">
                    <div class="sitemap">
                        <h3>Menu Utama</h3>
                        <ul>
                            <li><a href="<?php echo base_url()?>">Beranda</a></li>
                            <li><a href="<?php echo base_url('about')?>">Profil</a></li>
                            <li><a href="<?php echo base_url('artikel')?>">Berita </a></li>
                            <li><a href="<?php echo base_url('galeri')?>">Gallery</a></li>
                            <li><a href="<?php echo base_url('contact')?>">Kontak</a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-md-3">
                  <div class="sitemap">
                      <h3>Informasi</h3>
                      <ul>
                          <li><a href="<?php echo base_url('kpu')?>">Ketua & Anggota</a></li>
                          <li><a href="<?php echo base_url('sekretariat')?>">Sekretariat </a></li>
                          <li><a href="<?php echo base_url('pengumuman')?>">Pengumuman</a></li>
                          <li><a href="<?php echo base_url('agenda')?>">Agenda</a></li>
                          <li><a href="<?php echo base_url('download')?>">Download</a></li>
                      </ul>
                  </div>
                </div>
                <div class="col-md-3">
                  <div class="sitemap">
                      <h3>Link Terkait</h3>
                      <ul>
                          <li><a href="https://www.kpu.go.id/">KPU Republik Indonesia</a></li>
                          <li><a href="http://papua.kpu.go.id/index.html">KPU Provinsi Papua</a></li>
                          <li><a href="https://www.bawaslu.go.id/">Bawaslu Republik Indonesia</a></li>
                          <li><a href="http://papua.bawaslu.go.id/">Bawaslu Provinsi Papua</a></li>
                          <li><a href="http://kepulauanyapen.bawaslu.go.id/">Bawaslu Kab. Kepulauan Yapen</a></li>
                      </ul>
                  </div>
                </div>
                <div class="col-md-3">
                    <div class="address">
                        <h3>Hubungi Kami</h3>
                        <p><span>Alamat: </span> Jl. Maluku - Serui 98211</p>
                        <p>Email : kpud.kepyapen@gmail.com
                            <br> Phone : (0983) 34104</p>
                            <ul class="footer-social-icons">
                        <li><a href="https://www.facebook.com/kpukepyapen"><i class="fa fa-facebook fa-lg" aria-hidden="true"></i></a></li>
                        <li><a href="https://www.instagram.com/kpukepyapen"><i class="fa fa-instagram fa-lg" aria-hidden="true"></i></a></li>
                        <li><a href="https://www.twitter.com/kpukepyapen"><i class="fa fa-twitter fa-lg" aria-hidden="true"></i></a></li>
                            </ul>
                        </div>
                    </div>
                </div>
              
                <div class="col-md-12">
                <div class="foot-logo"><center>
                    <a href="<?php echo site_url();?>">
                        <img src="<?php echo base_url().'theme/images/kpu.png'?>" width="100px" class="img-fluid" alt="footer_logo">
                    </a>
                    <p><?php echo date('Y');?> © copyright by <a href="http://kab-kepulauanyapen.kpu.go.id" target="_blank">Tim IT Komisi Pemilihan Umum Kabupaten Kepulauan Yapen</a> <br>All rights reserved.</p>
                    </center></div>
                </div>
         </div>
        </footer>
        <!--//END FOOTER -->
    <!-- jQuery, Bootstrap JS. -->
    <script src="<?php echo base_url().'theme/js/jquery.min.js'?>"></script>
    <script src="<?php echo base_url().'theme/js/tether.min.js'?>"></script>
    <script src="<?php echo base_url().'theme/js/bootstrap.min.js'?>"></script>
    <!-- Plugins -->
    <script src="<?php echo base_url().'theme/js/moment.min.js'?>"></script>
    <script src="<?php echo base_url().'theme/js/fullcalendar.min.js'?>"></script>
    <script src="<?php echo base_url().'theme/js/owl.carousel.min.js'?>"></script>
    <script src="<?php echo base_url().'theme/js/validate.js'?>"></script>
    <script src="<?php echo base_url().'theme/js/tweetie.min.js'?>"></script>
    <!-- Subscribe -->
    <script src="<?php echo base_url().'theme/js/subscribe.js'?>"></script>
    <!-- Script JS -->
    <script src="<?php echo base_url().'theme/js/script.js'?>"></script>
</body>

</html>
