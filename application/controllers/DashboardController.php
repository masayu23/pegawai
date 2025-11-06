<?php

use application\controllers\MainController;

class DashboardController extends MainController {

    protected $user; // deklarasi properti user

    public function index()
    {
        $this->template('dashboard');
    }
}
