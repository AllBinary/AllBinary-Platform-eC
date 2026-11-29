// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ScreenInfo : JObject
{
public:
   int SMALL_WIDTH;
   int SMALL_HEIGHT;
   int MEDIUM_WIDTH;
   int MEDIUM_HEIGHT;

   void jfields_ScreenInfo()
   {
    this.SMALL_WIDTH = 320;
    this.SMALL_HEIGHT = 240;
    this.MEDIUM_WIDTH = 800;
    this.MEDIUM_HEIGHT = 600;
   }

   ScreenInfo jinit_ScreenInfo_0()
   {
      jinit_JObject_0();
      jfields_ScreenInfo();
      return this;
   }
};

ScreenInfo ScreenInfo_instance;

void ScreenInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScreenInfo_instance = (ScreenInfo { }).jinit_ScreenInfo_0();
}

ScreenInfo ScreenInfo_getInstance()
{
        return (ScreenInfo_jclinit(), ScreenInfo_instance);
}


