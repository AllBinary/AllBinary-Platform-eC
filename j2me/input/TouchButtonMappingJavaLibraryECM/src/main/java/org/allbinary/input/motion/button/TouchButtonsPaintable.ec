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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Paintable"
import "BasicColor"
import "BasicColorSetUtil"
import "TouchButtonFactory"
import "BasicArrayList"
import "TouchButton"
import "Graphics"

public class TouchButtonsPaintable : Paintable
{
public:
   BasicColor foregroundBasicColor;
   int foregroundColor;
   BasicColorSetUtil basicSetColorUtil;
   TouchButtonFactory touchButtonFactory;

   void jfields_TouchButtonsPaintable()
   {
    this.basicSetColorUtil = BasicColorSetUtil_getInstance();
    this.touchButtonFactory = TouchButtonFactory_getInstance();
   }
   TouchButtonsPaintable jinit_TouchButtonsPaintable_1(BasicColor basicColor)
   {
      jinit_Paintable_0();
      jfields_TouchButtonsPaintable();
      {
        this.foregroundBasicColor = basicColor;
        this.foregroundColor = basicColor.intValue();
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
      int jtemp1;
      int jtemp2;
        BasicArrayList list;
        TouchButton touchButton;
        list = this.touchButtonFactory.getList();
        this.basicSetColorUtil.setBasicColorP3(graphics, this.foregroundBasicColor, this.foregroundColor);
        touchButton = null;
        index--; jtemp1 = index;
        { int index; for (index = list.size(); jtemp1 >= 0; ) {
            touchButton = ((TouchButton)(list.objectArray[index]));
            touchButton.paint(graphics);
        } }
        index--; jtemp2 = index;
        { int index; for (index = list.size(); jtemp2 >= 0; ) {
            touchButton = ((TouchButton)(list.objectArray[index]));
            touchButton.paintHint(graphics);
        } }
   }
};


void TouchButtonsPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


