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
import "TrackedStrings"
import "GitProcessHelper"
import "BasicArrayList"
import "AbFile"
import "CommonDataFileStrings"
import "BasicArrayListD"

public class DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor : IncludeFileExtensionsBooleanFileVisitor
{
public:
   TrackedStrings trackedStrings;
   GitProcessHelper gitProcessHelper;
   JString includesString;

   void jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
   {
    this.trackedStrings = TrackedStrings_getInstance();
    this.gitProcessHelper = GitProcessHelper_getInstance();
   }
   DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(BasicArrayList filterStringBasicArrayList)
   {
      {
        jinit_IncludeFileExtensionsBooleanFileVisitor_1(filterStringBasicArrayList);
        jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor();
        this.includesString = null;
      }
      return this;
   }
   DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2(BasicArrayList filterStringBasicArrayList, JString includesString)
   {
      {
        jinit_IncludeFileExtensionsBooleanFileVisitor_1(filterStringBasicArrayList);
        jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor();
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
   virtual Boolean visit_2(AbFile file, JString fileNameString)
   {
        JString filePath;
        filePath = file.getPath();
        if (IncludeFileExtensionsBooleanFileVisitor::visit_2(file, fileNameString)) {
            if (!(filePath.contains(this.trackedStrings.APPLICATION) || filePath.contains(this.trackedStrings.APP) || filePath.contains(this.trackedStrings.HTML_TEMP))) {
                if (!(filePath.contains(this.trackedStrings.TARGET_PATH_WINDOWS) || filePath.contains(this.trackedStrings.TARGET_PATH_UNIX))) {
                    if (this.gitProcessHelper.isTracked(file)) {
                        return true;
                    } else {
                    }
                } else {
                }
            } else {
            }
        }
        return false;
   }
};


void DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_main_(JString * args)
{
      DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor jtemp2;
        CommonDataFileStrings commonFileStrings;
        BasicArrayList list;
        JString filePath;
        bool result;
        commonFileStrings = CommonDataFileStrings_getInstance();
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        list.add(commonFileStrings.JAVA);
        filePath = JR_lit("G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java");
        jtemp2 = (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor { }).jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(list);
        result = jtemp2.visit_1_AbFile(AbFile_createAbFileFromRawPath(filePath));
        JR_println(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(filePath), JR_ofString(JR_lit(" is Tracked: ")))), JR_ofBool(result))));
}


