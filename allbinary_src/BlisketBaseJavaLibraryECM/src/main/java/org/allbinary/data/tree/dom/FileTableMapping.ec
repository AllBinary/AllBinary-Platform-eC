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
// package org.allbinary.data.tree.dom
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TableMappingInterface"
import "AbFile"
import "BasicArrayListD"
import "BasicArrayList"
import "StdUtil"
import "HashMap"
import "AbPathData"
import "PathUtil"
import "FileData"

public class FileTableMapping : JObject
{
public:
   AbFile file;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   FileTableMapping jinit_FileTableMapping_1(AbFile file)
   {
      jinit_JObject_0();
      {
        this.file = file;
      }
      return this;
   }
   virtual JObject getKey()
   {
        return ((JObject)(this.file.getPath()));
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList filePropertyVector;
        filePropertyVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        filePropertyVector.add(this.file.getAbsolutePath());
        filePropertyVector.add(this.file.getCanonicalPath());
        filePropertyVector.add(this.file.getName());
        filePropertyVector.add(this.file.getParent());
        filePropertyVector.add(this.file.getPath());
        return filePropertyVector;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
      Boolean jtemp2;
      Boolean jtemp3;
      Boolean jtemp4;
      Boolean jtemp5;
        HashMap filePropertyHashMap;
        AbPathData pathData;
        PathUtil pathUtil;
        JString rootFileName;
        FileData fileData;
        jtemp1 = StdUtil_getInstance();
        filePropertyHashMap = jtemp1.createHashMap();
        pathData = AbPathData_getInstance();
        pathUtil = PathUtil_getInstance();
        rootFileName = pathData.getNameFromPath(pathUtil.getWithoutExtension(this.file.getPath()));
        fileData = FileData_getInstance();
        filePropertyHashMap.put(fileData.ROOT_NAME, rootFileName);
        jtemp2 = Boolean_valueOf(this.file.isFile());
        filePropertyHashMap.put(fileData.ISFILE, jtemp2.toString());
        jtemp3 = Boolean_valueOf(this.file.isDirectory());
        filePropertyHashMap.put(fileData.ISDIRECTORY, jtemp3.toString());
        jtemp4 = Boolean_valueOf(this.file.isHidden());
        filePropertyHashMap.put(fileData.ISHIDDEN, jtemp4.toString());
        jtemp5 = Boolean_valueOf(this.file.isAbsolute());
        filePropertyHashMap.put(fileData.ISABSOLUTE, jtemp5.toString());
        filePropertyHashMap.put(fileData.ABSOLUTE_PATH, this.file.getAbsolutePath());
        filePropertyHashMap.put(fileData.CANONICAL_PATH, this.file.getCanonicalPath());
        filePropertyHashMap.put(fileData.NAME, this.file.getName());
        filePropertyHashMap.put(fileData.PARENT, this.file.getParent());
        filePropertyHashMap.put(fileData.PATH, this.file.getPath());
        return filePropertyHashMap;
   }
};


void FileTableMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


