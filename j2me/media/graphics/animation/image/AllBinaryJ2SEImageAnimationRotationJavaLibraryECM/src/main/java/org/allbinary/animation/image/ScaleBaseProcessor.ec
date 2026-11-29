/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Image"

public class ScaleBaseProcessor : JObject
{
public:

   ScaleBaseProcessor jinit_ScaleBaseProcessor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void update(Image originalImage, Image * originalImageArray, Image * imageToShowArray, int index, float scaleX, float scaleY, float maxScaleX, float maxScaleY)
   {
   }
};

ScaleBaseProcessor ScaleBaseProcessor_instance;

void ScaleBaseProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScaleBaseProcessor_instance = (ScaleBaseProcessor { }).jinit_ScaleBaseProcessor_0();
}

ScaleBaseProcessor ScaleBaseProcessor_getInstance()
{
        return (ScaleBaseProcessor_jclinit(), ScaleBaseProcessor_instance);
}


