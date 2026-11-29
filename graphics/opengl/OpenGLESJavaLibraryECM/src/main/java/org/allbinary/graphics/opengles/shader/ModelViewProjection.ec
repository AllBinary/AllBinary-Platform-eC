/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.opengles.shader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ModelViewProjection : JObject
{
public:

   ModelViewProjection jinit_ModelViewProjection_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual float * get_()
   {
        return null;
   }
};

ModelViewProjection ModelViewProjection_instance;

void ModelViewProjection_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ModelViewProjection_instance = (ModelViewProjection { }).jinit_ModelViewProjection_0();
}

ModelViewProjection ModelViewProjection_getInstance()
{
        return (ModelViewProjection_jclinit(), ModelViewProjection_instance);
}


