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
import "ShaderManager"

public class LoadedShaderManager : JObject
{
public:

   LoadedShaderManager jinit_LoadedShaderManager_0()
   {
      jinit_JObject_0();
      return this;
   }
};

ShaderManager LoadedShaderManager_instance;

void LoadedShaderManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LoadedShaderManager_instance = (ShaderManager { }).jinit_ShaderManager_2(-1, -1);
}

ShaderManager LoadedShaderManager_getInstance()
{
        return (LoadedShaderManager_jclinit(), LoadedShaderManager_instance);
}


