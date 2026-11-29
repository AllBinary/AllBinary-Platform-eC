/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.logic.communication.http.file.upload
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbFile"
import "AbPath"

public class HttpFilePermissionsUtil : JObject
{
public:

   HttpFilePermissionsUtil jinit_HttpFilePermissionsUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void create(AbPath path)
   {
        AbFile file;
        file = AbFile_createAbFileFromAbPath(path);
        if (!file.isFile()) {
            file.createNewFile();
        }
   }
};

HttpFilePermissionsUtil HttpFilePermissionsUtil_instance;

void HttpFilePermissionsUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HttpFilePermissionsUtil_instance = (HttpFilePermissionsUtil { }).jinit_HttpFilePermissionsUtil_0();
}

HttpFilePermissionsUtil HttpFilePermissionsUtil_getInstance()
{
        return (HttpFilePermissionsUtil_jclinit(), HttpFilePermissionsUtil_instance);
}


