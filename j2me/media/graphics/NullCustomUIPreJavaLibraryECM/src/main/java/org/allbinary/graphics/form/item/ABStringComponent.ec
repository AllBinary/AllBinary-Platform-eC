// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicColorFactory"
import "BasicColor"

public class ABStringComponent : JObject
{
public:
   virtual BasicColor getBackgroundBasicColor()
   {
      BasicColorFactory jtemp3;
        jtemp3 = BasicColorFactory_getInstance();
        return jtemp3.WHITE;
   }
   ABStringComponent jinit_ABStringComponent_2(BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual BasicColor getForegroundBasicColor()
   {
      BasicColorFactory jtemp4;
        jtemp4 = BasicColorFactory_getInstance();
        return jtemp4.WHITE;
   }
   virtual void setForegroundBasicColor(BasicColor foregroundBasicColor)
   {
   }
};

ABStringComponent ABStringComponent_NULL_STRING_COMPONENT;

void ABStringComponent_jclinit()
{
   static bool jdone = false;
      BasicColorFactory jtemp1;
      BasicColorFactory jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = BasicColorFactory_getInstance();
    jtemp2 = BasicColorFactory_getInstance();
    
   ABStringComponent_NULL_STRING_COMPONENT = (ABStringComponent { }).jinit_ABStringComponent_2(jtemp1.BLACK, jtemp2.WHITE);
}


