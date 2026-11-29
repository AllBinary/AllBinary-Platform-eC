// Generated Code Do Not Modify
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "R_drawable"
import "R_id"
import "R_layout"
import "R_raw"
import "R_string"

public class AndroidResources : JObject
{
public:
   R_drawable drawable;
   R_id id;
   R_layout layout;
   R_raw raw;
   R_string string;

   void jfields_AndroidResources()
   {
    this.drawable = (R_drawable { }).jinit_R_drawable_0();
    this.id = (R_id { }).jinit_R_id_0();
    this.layout = (R_layout { }).jinit_R_layout_0();
    this.raw = (R_raw { }).jinit_R_raw_0();
    this.string = (R_string { }).jinit_R_string_0();
   }

   AndroidResources jinit_AndroidResources_0()
   {
      jinit_JObject_0();
      jfields_AndroidResources();
      return this;
   }
};

AndroidResources AndroidResources_instance;

void AndroidResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AndroidResources_instance = (AndroidResources { }).jinit_AndroidResources_0();
}

AndroidResources AndroidResources_getInstance()
{
        return (AndroidResources_jclinit(), AndroidResources_instance);
}


