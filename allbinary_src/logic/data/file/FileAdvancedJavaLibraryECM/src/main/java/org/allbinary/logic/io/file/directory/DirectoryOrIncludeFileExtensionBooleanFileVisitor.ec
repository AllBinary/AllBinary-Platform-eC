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
import "IncludeFileExtensionsBooleanFileVisitor"
import "BasicArrayList"
import "AbFile"

public class DirectoryOrIncludeFileExtensionBooleanFileVisitor : IncludeFileExtensionsBooleanFileVisitor
{
public:
   JString includesString;
   DirectoryOrIncludeFileExtensionBooleanFileVisitor jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(BasicArrayList filterStringBasicArrayList)
   {
      {
        jinit_IncludeFileExtensionsBooleanFileVisitor_1(filterStringBasicArrayList);
        this.includesString = null;
      }
      return this;
   }
   DirectoryOrIncludeFileExtensionBooleanFileVisitor jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2(BasicArrayList filterStringBasicArrayList, JString includesString)
   {
      {
        jinit_IncludeFileExtensionsBooleanFileVisitor_1(filterStringBasicArrayList);
        this.includesString = includesString;
      }
      return this;
   }
   virtual Boolean visit_1_AbFile(AbFile file)
   {
      JString jtemp1;
        if (file.isDirectory()) {
            return true;
        }
        jtemp1 = file.getAbsolutePath();
        if (this.includesString == null || jtemp1.indexOf_1(this.includesString) >= 0) {
            return IncludeFileExtensionsBooleanFileVisitor::visit_1_AbFile(file);
        } else {
            return false;
        }
   }
};


void DirectoryOrIncludeFileExtensionBooleanFileVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


