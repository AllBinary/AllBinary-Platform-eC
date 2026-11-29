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
import "BasicArrayList"

public class ShaderManager : JObject
{
public:
   CommonStrings commonStrings;
   JString LOAD_SHADER;
   JString __VERSION__;
   int GL_VERTEX_SHADER;
   int GL_FRAGMENT_SHADER;

   void jfields_ShaderManager()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.LOAD_SHADER = JR_lit("loadShader");
    this.__VERSION__ = JR_lit("__VERSION__");
   }
   ShaderManager jinit_ShaderManager_2(int GL_VERTEX_SHADER, int GL_FRAGMENT_SHADER)
   {
      jinit_JObject_0();
      jfields_ShaderManager();
      {
        this.GL_VERTEX_SHADER = GL_VERTEX_SHADER;
        this.GL_FRAGMENT_SHADER = GL_FRAGMENT_SHADER;
      }
      return this;
   }
   virtual int load(JObject gl, JString resource, JString * shaderAsStringArray, int shaderType)
   {
        return -1;
   }
   virtual int loadShader(JObject gl, JString resource, BasicArrayList stringList, int shaderType)
   {
        return -1;
   }
};

ShaderManager ShaderManager_instance;

void ShaderManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ShaderManager_instance = (ShaderManager { }).jinit_ShaderManager_2(-1, -1);
}

ShaderManager ShaderManager_getInstance()
{
        return (ShaderManager_jclinit(), ShaderManager_instance);
}


