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
import "StringUtil"
import "BasicArrayListUtil"
import "BasicArrayList"

public class Shader : JObject
{
public:
   JString shaderName;
   BasicArrayList shaderStringList;
   JString shaderAsString;
   int shaderHandle;

   void jfields_Shader()
   {
      StringUtil jtemp1;
      BasicArrayListUtil jtemp2;
      StringUtil jtemp3;
    jtemp1 = StringUtil_getInstance();
    this.shaderName = jtemp1.EMPTY_STRING;
    jtemp2 = BasicArrayListUtil_getInstance();
    this.shaderStringList = jtemp2.getImmutableInstance();
    jtemp3 = StringUtil_getInstance();
    this.shaderAsString = jtemp3.EMPTY_STRING;
   }

   Shader jinit_Shader_0()
   {
      jinit_JObject_0();
      jfields_Shader();
      return this;
   }
};


void Shader_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


