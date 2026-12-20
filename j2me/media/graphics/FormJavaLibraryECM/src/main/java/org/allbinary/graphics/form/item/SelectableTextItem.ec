/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABTextItem"
import "BasicColor"
import "ABStringComponent"
import "Graphics"

public class SelectableTextItem : ABTextItem
{
public:
   SelectableTextItem jinit_SelectableTextItem_5(JString label, int layout, JString altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ABTextItem_5(label, layout, altText, backgroundBasicColor, foregroundBasicColor);
      }
      return this;
   }
   virtual bool isFocusable()
   {
        return true;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
      BasicColor jtemp1;
        ABStringComponent stringComponent;
        this.myFontProcessor.process(graphics);
        stringComponent = this.getLabelStringComponent();
        if (stringComponent != null) {
            jtemp1 = stringComponent.getForegroundBasicColor();
            graphics.setColor_1_int(jtemp1.intValue());
        }
        graphics.drawString_4_Stringintintint(this.getLabel(), x + 2, y, 0);
   }
};


void SelectableTextItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


