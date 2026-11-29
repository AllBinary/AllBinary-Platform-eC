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
// package org.allbinary.logic.io.file.filter
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "FileFilter"
import "VisitorInterface"
import "FileWrapperUtil"
import "AbFile"
import "File"

public class VisitorFileFilter : JObject
{
public:
   JObject booleanVisitorInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "FileFilter") || JObject::jimplements(jname);
   }
   VisitorFileFilter jinit_VisitorFileFilter_1(JObject booleanVisitorInterface)
   {
      jinit_JObject_0();
      {
        this.booleanVisitorInterface = booleanVisitorInterface;
      }
      return this;
   }
   virtual bool accept_1_File(File file)
   {
        AbFile abFile;
        bool isFileAcceptable;
        abFile = FileWrapperUtil_wrapFile(file);
        isFileAcceptable = (((Boolean)(((JObject)((void * (*)(void *, void *))JR_method(this.booleanVisitorInterface, "visit"))(this.booleanVisitorInterface, abFile))))).booleanValue();
        return isFileAcceptable || file.isDirectory();
   }
   virtual bool accept_1_AbFile(AbFile file)
   {
        bool isFileAcceptable;
        isFileAcceptable = (((Boolean)(((JObject)((void * (*)(void *, void *))JR_method(this.booleanVisitorInterface, "visit"))(this.booleanVisitorInterface, file))))).booleanValue();
        return isFileAcceptable || file.isDirectory();
   }
};


void VisitorFileFilter_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


