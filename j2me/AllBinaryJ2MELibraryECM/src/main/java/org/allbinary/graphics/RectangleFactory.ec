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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Rectangle"
import "PointFactory"

public class RectangleFactory : JObject
{
public:

   RectangleFactory jinit_RectangleFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

Rectangle RectangleFactory_SINGLETON;
Rectangle * * RectangleFactory_ARRAY_OF_ARRAYS;

void RectangleFactory_jclinit()
{
   static bool jdone = false;
      PointFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = PointFactory_getInstance();
    
   RectangleFactory_SINGLETON = (Rectangle { }).jinit_Rectangle_3(jtemp1.ZERO_ZERO, 0, 0);
   
   RectangleFactory_ARRAY_OF_ARRAYS = ((Rectangle * *) JR_newArray2(sizeof(Rectangle), 2, 0, 0));
}


