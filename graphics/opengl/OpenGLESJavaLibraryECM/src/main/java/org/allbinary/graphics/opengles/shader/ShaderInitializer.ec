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
import "CommonStrings"
import "GL10"
import "Shader"

public class ShaderInitializer : JObject
{
public:
   CommonStrings commonStrings;

   void jfields_ShaderInitializer()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   ShaderInitializer jinit_ShaderInitializer_0()
   {
      jinit_JObject_0();
      jfields_ShaderInitializer();
      return this;
   }
   virtual int init(JObject gl, Shader * shader, JString * attributeArray)
   {
        return -1;
   }
};

ShaderInitializer ShaderInitializer_instance;

void ShaderInitializer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ShaderInitializer_instance = (ShaderInitializer { }).jinit_ShaderInitializer_0();
}

ShaderInitializer ShaderInitializer_getInstance()
{
        return (ShaderInitializer_jclinit(), ShaderInitializer_instance);
}


