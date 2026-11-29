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
// package org.allbinary.logic.io.path
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonSeps"
import "StringUtil"
import "FilePathData"

//Used to correct user input for paths
public class AbPathData : JObject
{
public:
   JString EXTENSION_SEP;
   uint16 SEPARATORCHAR;
   JString SEPARATOR;

   void jfields_AbPathData()
   {
      CommonSeps jtemp1;
      CommonSeps jtemp2;
    jtemp1 = CommonSeps_getInstance();
    this.EXTENSION_SEP = jtemp1.PERIOD;
    this.SEPARATORCHAR = ((uint16) '/');
    jtemp2 = CommonSeps_getInstance();
    this.SEPARATOR = jtemp2.FORWARD_SLASH;
   }
   AbPathData jinit_AbPathData_0()
   {
      jinit_JObject_0();
      jfields_AbPathData();
      {
      }
      return this;
   }
   virtual int getExtensionIndex(JString filePath)
   {
        int indexOfFileExtensionDelmiter;
        int indexOfLatDelimiter;
        indexOfFileExtensionDelmiter = filePath.lastIndexOf_1(this.EXTENSION_SEP);
        indexOfLatDelimiter = filePath.lastIndexOfChar_1(this.SEPARATORCHAR);
        if (indexOfFileExtensionDelmiter < 0) {
            return -1;
        }
        if (indexOfFileExtensionDelmiter < indexOfLatDelimiter) {
            return -1;
        }
        return indexOfFileExtensionDelmiter;
   }
   virtual JString getExtensionWithDot(JString filePath)
   {
      StringUtil jtemp3;
        int indexOfFileExtensionDelmiter;
        JString extension;
        indexOfFileExtensionDelmiter = this.getExtensionIndex(filePath);
        jtemp3 = StringUtil_getInstance();
        extension = jtemp3.EMPTY_STRING;
        if (indexOfFileExtensionDelmiter >= 0) {
            extension = filePath.substring_1(indexOfFileExtensionDelmiter);
        }
        return extension;
   }
   virtual JString getExtension(JString filePath)
   {
      StringUtil jtemp4;
        int indexOfFileExtensionDelmiter;
        JString extension;
        indexOfFileExtensionDelmiter = this.getExtensionIndex(filePath);
        jtemp4 = StringUtil_getInstance();
        extension = jtemp4.EMPTY_STRING;
        if (indexOfFileExtensionDelmiter >= 0) {
            extension = filePath.substring_1(indexOfFileExtensionDelmiter + 1);
        }
        return extension;
   }
   virtual JString getNameFromPath(JString path)
   {
      FilePathData jtemp5;
        int endIndex;
        endIndex = path.lastIndexOfChar_1(this.SEPARATORCHAR);
        if (endIndex < 0) {
            jtemp5 = FilePathData_getInstance();
            endIndex = path.lastIndexOfChar_1(jtemp5.SEPARATORCHAR);
        }
        if (endIndex < 0) {
            return path;
        }
        if (path.length() == endIndex + 1) {
            JString categoryName;
            categoryName = path.substring_2(0, endIndex);
            return this.getNameFromPath(categoryName);
        } else {
            JString categoryName;
            categoryName = path.substring_1(endIndex + 1);
            return categoryName;
        }
   }
   virtual JString removeNameFromPath(JString path)
   {
      FilePathData jtemp6;
      StringUtil jtemp7;
        int endIndex;
        endIndex = path.lastIndexOfChar_1(this.SEPARATORCHAR);
        if (endIndex < 0) {
            jtemp6 = FilePathData_getInstance();
            endIndex = path.lastIndexOfChar_1(jtemp6.SEPARATORCHAR);
        }
        if (endIndex < 0) {
            jtemp7 = StringUtil_getInstance();
            return jtemp7.EMPTY_STRING;
        }
        if (path.length() == endIndex + 1) {
            return this.removeNameFromPath(path.substring_2(0, endIndex - 1));
        } else {
            JString pathWithoutName;
            pathWithoutName = path.substring_2(0, endIndex);
            return pathWithoutName;
        }
   }
};

AbPathData AbPathData_instance;

void AbPathData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbPathData_instance = (AbPathData { }).jinit_AbPathData_0();
}

AbPathData AbPathData_getInstance()
{
        return (AbPathData_jclinit(), AbPathData_instance);
}


