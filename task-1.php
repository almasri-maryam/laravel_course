<?php 

 trait Feature1  
 {
    public function show()
    {
        echo 'this is Feature -1- <br/>' ;
    }
 }


 trait Feature2  
 {
    public function show()
    {
        echo 'this is feature -2- <br/>';
    }
 }

class format 
{
    use Feature1 , Feature2
    {
        
        Feature1 :: show insteadof Feature2 ;
        Feature2 :: show as show2 ;
    }

}

$format1 = new format;

$format1->show();
$format1->show2();

