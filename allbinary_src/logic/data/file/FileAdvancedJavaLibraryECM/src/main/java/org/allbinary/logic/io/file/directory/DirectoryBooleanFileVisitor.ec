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
// package org.allbinary.logic.io.file.directory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VisitorInterface"
import "AbFile"

public class DirectoryBooleanFileVisitor : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VisitorInterface") || JObject::jimplements(jname);
   }
   DirectoryBooleanFileVisitor jinit_DirectoryBooleanFileVisitor_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
        return ((JObject)(this.visit_1_AbFile(((AbFile)(anyType)))));
   }
   virtual Boolean visit_1_AbFile(AbFile file)
   {
        if (file.isDirectory()) {
            return true;
        }
        return false;
   }
};


void DirectoryBooleanFileVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


