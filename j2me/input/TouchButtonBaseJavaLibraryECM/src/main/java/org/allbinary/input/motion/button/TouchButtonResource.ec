/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TouchButtonResource : JObject
{
public:
   JString RESOURCE;
   JString HINT;
   TouchButtonResource jinit_TouchButtonResource_2(JString resource, JString hint)
   {
      jinit_JObject_0();
      {
        this.RESOURCE = resource;
        this.HINT = hint;
      }
      return this;
   }
};


void TouchButtonResource_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


