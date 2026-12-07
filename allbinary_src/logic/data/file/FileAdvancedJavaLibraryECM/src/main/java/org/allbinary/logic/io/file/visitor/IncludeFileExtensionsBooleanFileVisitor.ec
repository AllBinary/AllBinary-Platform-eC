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
// package org.allbinary.logic.io.file.visitor
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BooleanFileVisitor"
import "BasicArrayList"
import "AbFile"

public class IncludeFileExtensionsBooleanFileVisitor : BooleanFileVisitor
{
public:
   IncludeFileExtensionsBooleanFileVisitor jinit_IncludeFileExtensionsBooleanFileVisitor_1(BasicArrayList filterStringBasicArrayList)
   {
      {
        jinit_BooleanFileVisitor_1(filterStringBasicArrayList);
      }
      return this;
   }
   virtual Boolean visit_1_AbFile(AbFile file)
   {
      BasicArrayList jtemp1;
        jtemp1 = this.getFilterStringBasicArrayList();
        if (jtemp1.size() == 0) {
            return false;
        }
        return BooleanFileVisitor::visit_1_AbFile(file);
   }
   virtual Boolean visit_2(AbFile file, JString fileNameString)
   {
        JString fileNameAndExtension;
        fileNameAndExtension = file.getPath();
        if (fileNameAndExtension.length() > fileNameString.length()) {
            int startIndex;
            JString fileName;
            startIndex = fileNameAndExtension.length() - fileNameString.length();
            fileName = fileNameAndExtension.substring_1(startIndex);
            if (fileName.compareTo(fileNameString) == 0) {
                return true;
            }
        }
        return false;
   }
};


void IncludeFileExtensionsBooleanFileVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


