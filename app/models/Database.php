<?php 

class Database {
    private $server;
    private $username;
    private $password;
    private $db;
    private $connection;

    public function __construct($server, $username, $password, $db) {
        $this->server = $server;
        $this->username = $username;
        $this->password = $password;
        $this->db = $db;
    }

    public function connect(){
        $this->connection = new mysqli($this->server, $this->username, $this->password, $this->db);

        if($this->connection->connect_error){
           die("Error occured! " . $this->connection->connect_error);
        }

        return $this->connection;
    }
}

$host = getenv('DB_HOST') ?: 'localhost:3309';
$user = getenv('DB_USER') ?: 'root';
$pass = getenv('DB_PASSWORD') ?: '';
$dbname = getenv('DB_NAME') ?: 'nexaraso_risi_rasa';

$db_conn = (new Database($host, $user, $pass, $dbname))->connect();

?>