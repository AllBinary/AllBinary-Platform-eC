// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABCustomItem"
import "StringUtil"
import "BasicColorFactory"
import "BasicColor"

public class ABCustomGaugeItem : ABCustomItem
{
public:
   ABCustomGaugeItem jinit_ABCustomGaugeItem_5(JString label, int maxValue, int initialValue, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ABCustomItem_3(label, backgroundBasicColor, foregroundBasicColor);
      }
      return this;
   }
};

ABCustomGaugeItem ABCustomGaugeItem_NULL_GAUGE_ITEM;

void ABCustomGaugeItem_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
      BasicColorFactory jtemp2;
      BasicColorFactory jtemp3;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    jtemp2 = BasicColorFactory_getInstance();
    jtemp3 = BasicColorFactory_getInstance();
    
   ABCustomGaugeItem_NULL_GAUGE_ITEM = (ABCustomGaugeItem { }).jinit_ABCustomGaugeItem_5(jtemp1.EMPTY_STRING, 1, 0, jtemp2.BLACK, jtemp3.WHITE);
}


