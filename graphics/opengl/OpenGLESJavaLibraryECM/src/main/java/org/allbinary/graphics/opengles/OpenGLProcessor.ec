// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "GL10"

public class OpenGLProcessor : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_OpenGLProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }

   OpenGLProcessor jinit_OpenGLProcessor_0()
   {
      jinit_JObject_0();
      jfields_OpenGLProcessor();
      return this;
   }
   virtual void process(JObject gl)
   {
   }
};


void OpenGLProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


