{%macro trimmer(column,node)%}
    {{column | trim | lower}}
{%endmacro%}