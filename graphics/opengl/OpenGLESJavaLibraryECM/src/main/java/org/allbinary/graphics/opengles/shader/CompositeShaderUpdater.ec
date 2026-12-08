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
import "ShaderUpdater"
import "CommonSeps"
import "ShaderStrings"
import "StringUtil"
import "NullUtil"
import "GL10"
import "EGLConfig"

public class CompositeShaderUpdater : ShaderUpdater
{
public:
   CommonSeps commonSeps;
   ShaderStrings shaderStrings;
   int * uniformBlockHandleArray;
   JString * uniformBlockArray;
   int * uniformHandleArray;
   JString * uniformArray;
   int * attributeHandleArray;
   JString * attributeArray;

   void jfields_CompositeShaderUpdater()
   {
    this.commonSeps = CommonSeps_getInstance();
    this.shaderStrings = ShaderStrings_getInstance();
   }
   CompositeShaderUpdater jinit_CompositeShaderUpdater_4(JString * uniformBlockArray, JString * uniformArray, JString * attributeArray, int * attributeHandleArray)
   {
      jinit_ShaderUpdater_0();
      jfields_CompositeShaderUpdater();
      {
        this.uniformBlockArray = uniformBlockArray;
        this.uniformBlockHandleArray = ((int *) JR_newArray(sizeof(int), JR_len(this.uniformBlockArray)));
        this.uniformArray = uniformArray;
        this.uniformHandleArray = ((int *) JR_newArray(sizeof(int), JR_len(this.uniformArray)));
        this.attributeArray = attributeArray;
        this.attributeHandleArray = attributeHandleArray;
      }
      return this;
   }
   virtual void onSurfaceCreated_3(JObject gl, EGLConfig eglConfig, int programHandle)
   {
   }
   virtual void onSurfaceDestroyed(JObject gl)
   {
   }
};

CompositeShaderUpdater CompositeShaderUpdater_instanceC;

void CompositeShaderUpdater_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
      NullUtil jtemp4;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    jtemp2 = StringUtil_getInstance();
    jtemp3 = StringUtil_getInstance();
    jtemp4 = NullUtil_getInstance();
    
   CompositeShaderUpdater_instanceC = (CompositeShaderUpdater { }).jinit_CompositeShaderUpdater_4((void *)(jtemp1.getArrayInstance()), (void *)(jtemp2.getArrayInstance()), (void *)(jtemp3.getArrayInstance()), (void *)(jtemp4.NULL_INT_ARRAY));
}

CompositeShaderUpdater CompositeShaderUpdater_getInstance()
{
        return (CompositeShaderUpdater_jclinit(), CompositeShaderUpdater_instanceC);
}


