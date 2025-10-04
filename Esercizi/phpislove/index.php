<?php
if(isset($_GET['source'])){
    highlight_file(__FILE__);
    return;
}
// error_reporting(0);
// $flag = getenv('FLAG');
$flag = "you-got-me";
?>
<html>
<head>
    <meta charset="utf-8">
    <title>PHPisLovePHPisLife</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" type="text/css" media="screen" href="https://cdnjs.cloudflare.com/ajax/libs/bulma/0.7.4/css/bulma.min.css">
</head>
<body>
<section class="hero">
  <div class="hero-body">
    <div class="container">
      <h1 class="title">
        PHPisLovePHPisLife
      </h1>
      <h2 class="subtitle">
         You can view the source code <a href="/?source">here</a>
      </h2>
    </div>
  </div>
</section>
    <section class="section">
        <div class="columns">
            <div class="column"></div>
            <div class="column">
                <div class="container">
    
                    <form method="POST">
                        <div class="field">
                            <div class="control">
                                <input class="input" type="text" placeholder="Put some code" name="code">
                             </div>
                        </div>
                        <div class="field">
                            <div class="control">
                            <input class="submit" type="submit" placeholder="Send" value="Send">
                            </div>
                        </div>      
                    </form>
                </div>
            
            <div class="box">
            <pre class="has-background-white">
<?php 

function create_function_php8($args, $code) {

    // try to infer "byref"
    $byref = false;
    if (strpos($args, "&") !== false) {
        $byref = true;
    }

    if ($byref === true) {
        $func = function (&...$runtimeArgs) use ($args, $code, $byref) {
            echo "eval'd";
            return eval($code);
        };
    } else {
        $func = function (...$runtimeArgs) use ($args, $code, $byref) {
            echo "eval'd";
            return eval($code);
        };
    }

    return $func;
}

function is_autoload_working() {
    true;
}


if(isset($_POST['code'])){
    
    echo "Flag: " . $flag . '<br>';

    $code = $_POST['code'];
    // I <3 blacklists
    $characters = ['\`', '\[', '\*', '\.', '\\\\', '\='];
    $classes = get_declared_classes();
    $functions = get_defined_functions()['internal'];
    $strings = ['eval', 'include', 'require', 'function', 'flag', 'echo'];
    $variables =  ['_GET', '_POST', '_COOKIE', '_REQUEST', '_SERVER', '_FILES', '_ENV', 'HTTP_ENV_VARS', '_SESSION', 'GLOBALS'];
    
    $blacklist = array_merge($characters, $classes, $functions, $variables,$strings);
    
    // $dump = '';
    foreach ($blacklist as $blacklisted) {
        
        // $dump = $dump . $blacklisted . '<br>';

        if (preg_match ('/' . $blacklisted . '/im', $code)) {
            
            $output = 'No hacks pls';
        }
    }
    // echo $dump;

    if(!isset($output)){
        // !! CONTROLLI
        $my_function_php8 = create_function_php8('',$code);
        // echo 'Name: ' . $my_function . '<br>';
        echo 'Code: ' . $code . '<br>';
        $args = '';
        echo 'Args: ' . $args . '<br>';
        $declaration = sprintf('function &%s(%s) {%s}',$functionName,$args,$code);
        echo 'Declaration: ' . $declaration . '<br>';
        echo 'Eval Code: --------------'  . '<br>';
        $eval = eval($code);
        echo '<br>';
        echo 'Eval\'d Code. ------------' . '<br>';
        echo 'Eval: ' . $eval . '<br>';


        // !!

        $my_function = create_function('', $code);
        echo 'Name: ' . $my_function . '<br>';
        // $output = $my_function(); // I don't trust you
        $output = 'This function is disabled.';
    }
    echo $output;
}
                ?>
            </pre>
            </div>

                </div>
            <div class="column"></div>
                </div>
    </section>
</body>
</html>
