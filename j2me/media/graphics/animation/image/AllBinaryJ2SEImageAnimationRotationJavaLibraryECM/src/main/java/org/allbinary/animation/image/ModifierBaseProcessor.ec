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
import "BasicColor"

public class ModifierBaseProcessor : JObject
{
public:

   ModifierBaseProcessor jinit_ModifierBaseProcessor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void updateColor(ImageModifierUtil imageModifierUtil, Image originalImage, Image imageToShow, int index, BasicColor basicColor)
   {
   }
   virtual void updateAlpha(ImageModifierUtil imageModifierUtil, Image originalImage, Image imageToShow, int index, int alpha)
   {
   }
};

ModifierBaseProcessor ModifierBaseProcessor_instance;

void ModifierBaseProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ModifierBaseProcessor_instance = (ModifierBaseProcessor { }).jinit_ModifierBaseProcessor_0();
}

ModifierBaseProcessor ModifierBaseProcessor_getInstance()
{
        return (ModifierBaseProcessor_jclinit(), ModifierBaseProcessor_instance);
}


