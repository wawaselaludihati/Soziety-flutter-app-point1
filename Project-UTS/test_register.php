<?php

$ch = curl_init('http://127.0.0.1:8000/api/register');
$data = [
    'name' => 'CurlTest',
    'email' => 'curltest_'.time().'@example.com',
    'password' => 'secret',
    'password_confirmation' => 'secret',
];
curl_setopt($ch, CURLOPT_POST, 1);
curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($data));
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
curl_setopt($ch, CURLOPT_HTTPHEADER, ['Content-Type: application/json', 'Accept: application/json']);
$res = curl_exec($ch);
$info = curl_getinfo($ch);
var_dump($info['http_code']);
var_dump($res);
curl_close($ch);
