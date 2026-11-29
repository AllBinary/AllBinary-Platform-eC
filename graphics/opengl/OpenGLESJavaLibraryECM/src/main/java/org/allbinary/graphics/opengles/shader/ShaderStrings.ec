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

public class ShaderStrings : JObject
{
public:
   JString NO_PROGRAM_HANDLE;
   JString UNIFORM_BLOCK_HANDLE;
   JString UNIFORM_HANDLE;
   JString UNIFORM_ATTRIBUTE_HANDLE;

   void jfields_ShaderStrings()
   {
    this.NO_PROGRAM_HANDLE = JR_lit("No program handle");
    this.UNIFORM_BLOCK_HANDLE = JR_lit("Uniform Block Handle: ");
    this.UNIFORM_HANDLE = JR_lit("Uniform Handle: ");
    this.UNIFORM_ATTRIBUTE_HANDLE = JR_lit("Uniform Attribute Handle: ");
   }

   ShaderStrings jinit_ShaderStrings_0()
   {
      jinit_JObject_0();
      jfields_ShaderStrings();
      return this;
   }
};

ShaderStrings ShaderStrings_instance;

void ShaderStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ShaderStrings_instance = (ShaderStrings { }).jinit_ShaderStrings_0();
}

ShaderStrings ShaderStrings_getInstance()
{
        return (ShaderStrings_jclinit(), ShaderStrings_instance);
}


