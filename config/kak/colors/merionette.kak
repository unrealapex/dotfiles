# merionette theme

# This was ported from helix
# TODO: add terminal colorscheme

evaluate-commands %sh{

    # define colors
    blue0=rgb:65aba3
    dark_red0=rgb:190f0f
    dark_red1=rgb:331c1e
    dark_red2=rgb:2c1617
    dark_red3=rgb:442022
    dark_red4=rgb:704144
    green0=rgb:8ea84d
    green1=rgb:6db269
    orange0=rgb:ff7550
    orange1=rgb:eb842b
    pink0=rgb:622b30
    pink1=rgb:d2505f
    pink2=rgb:d95362
    pink3=rgb:c79295
    pink4=rgb:e97e8a
    violet0=rgb:ce8b9f
    white0=rgb:cebabf

    printf "%s\n" "
    # Code
    face global value         $orange0
    # TODO: maybe make this $blue0
    face global type          $orange0
    face global function      $green0+b
    face global variable      $white0
    face global identifier    $blue0
    face global string        $violet0
    face global error         $orange1
    face global keyword       $orange1
    face global operator      $orange1
    face global attribute     $orange1
    face global comment       $pink1+i
    face global documentation comment

    # #include <...>
    face global meta       $pink2

    # Markup
    face global title  $blue0
    face global header $orange1+b
    face global mono   $pink2
    face global block  $white0
    face global link   $green1
    face global bullet $white0
    face global list   $white0

    # Builtin
    face global Default            $white0,$dark_red0

    face global PrimarySelection   default,$dark_red3
    face global SecondarySelection default,$dark_red4

    face global PrimaryCursor      $dark_red0,$pink3
    face global PrimaryCursorEol      PrimaryCursor
    face global SecondaryCursor    $pink4,$pink0
    face global SecondaryCursorEol    SecondaryCursor    

    face global LineNumbers        $white0
    # FIXME: this doesn't work
    face global LineNumberCursor   $pink4

    # Bottom menu:
    # text + background
    face global MenuBackground     $white0,$dark_red3
    face global MenuForeground     $orange1,$dark_red1+b

    # completion menu info
    face global MenuInfo           MenuBackground

    # assistant, [+]
    face global Information        $white0,$dark_red2

    face global Error              $white0
    face global DiagnosticError    $orange1+c
    face global DiagnosticWarning  $green1+c
    face global StatusLine         Default

    # Status line
    face global StatusLineMode     Default      # insert, prompt, enter key ...
    face global StatusLineValue    Default # param=value, reg=value. ex: \"ey
    face global StatusLineInfo     Default
    face global StatusCursor       $white0,$white0+bg

    face global Prompt             Default # :
    face global MatchingChar       $pink4,$pink0         # (), {}
    face global BufferPadding      $white0,default   # EOF tildas (~)

    # Whitespace characters
    face global Whitespace         $dark_red4
    "
}
