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
// package org.allbinary.input.automation.module.generic.constraints
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionRectangleConstraints"
import "Dimension"
import "BufferedImage"
import "Rectangle"

public class NoMotionRectangleConstraints : MotionRectangleConstraints
{
public:
   NoMotionRectangleConstraints jinit_NoMotionRectangleConstraints_0()
   {
      jinit_MotionRectangleConstraints_0();
      {
        this.setMinDimension((Dimension { }).jinit_Dimension_2(0, 0));
        this.setMinArea(0);
        this.setMaxDimension((Dimension { }).jinit_Dimension_2((Integer_jclinit(), Integer_MAX_VALUE), (Integer_jclinit(), Integer_MAX_VALUE)));
        this.setMaxMotionRectangles((Integer_jclinit(), Integer_MAX_VALUE));
      }
      return this;
   }
   virtual bool isValid(Long frame, BufferedImage bufferedImage, Rectangle rectangle)
   {
        return true;
   }
};


void NoMotionRectangleConstraints_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


