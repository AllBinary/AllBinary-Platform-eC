/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.logic.io.file.directory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VisitorInterface"
import "FileFilter"
import "File"

public class DirectoryFileVisitor : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VisitorInterface") || !strcmp(jname, "FileFilter") || JObject::jimplements(jname);
   }
   DirectoryFileVisitor jinit_DirectoryFileVisitor_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual bool accept(File arg0)
   {
        return (((Boolean)(this.visit(((JObject)(arg0)))))).booleanValue();
   }
   virtual JObject visit(JObject anyType)
   {
        File file;
        int index;
        File aFile;
        file = ((File)(anyType));
        index = 1;
        aFile = file.getParentFile();
        while (((aFile = aFile.getParentFile())) != null) {
            index++;
        }
        if (file.isDirectory() && index < 5) {
            return true;
        }
        return false;
   }
};


void DirectoryFileVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


