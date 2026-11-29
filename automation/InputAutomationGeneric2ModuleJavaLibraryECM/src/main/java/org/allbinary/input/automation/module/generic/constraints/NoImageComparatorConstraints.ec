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
import "ImageComparatorConstraints"
import "GPoint"
import "Color"
import "BufferedImage"

public class NoImageComparatorConstraints : ImageComparatorConstraints
{
public:
   NoImageComparatorConstraints jinit_NoImageComparatorConstraints_0()
   {
      {
        jinit_ImageComparatorConstraints_1(1);
        this.setMaxNonMatchingPixelDeltas((Integer_jclinit(), Integer_MAX_VALUE));
      }
      return this;
   }
   virtual bool isColorAllowed(int frame, GPoint point, Color color)
   {
        return true;
   }
   virtual bool isImageValid(BufferedImage bufferedImage)
   {
        return true;
   }
};


void NoImageComparatorConstraints_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


