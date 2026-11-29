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
import "ImageModifierUtil"
import "Image"

public class AlphaBaseProcessor : JObject
{
public:

   AlphaBaseProcessor jinit_AlphaBaseProcessor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void setAlpha(ImageModifierUtil imageModifierUtil, Image originalImage, Image imageToShow, int alpha)
   {
   }
};

AlphaBaseProcessor AlphaBaseProcessor_instance;

void AlphaBaseProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AlphaBaseProcessor_instance = (AlphaBaseProcessor { }).jinit_AlphaBaseProcessor_0();
}

AlphaBaseProcessor AlphaBaseProcessor_getInstance()
{
        return (AlphaBaseProcessor_jclinit(), AlphaBaseProcessor_instance);
}


