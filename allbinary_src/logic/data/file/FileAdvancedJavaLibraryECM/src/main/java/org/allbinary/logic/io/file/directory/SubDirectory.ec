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
import "Directory"
import "BasicArrayList"
import "FileFilter"
import "AbFile"
import "StringMaker"
import "CommonSeps"

public class SubDirectory : JObject
{
public:
   Directory directory;

   void jfields_SubDirectory()
   {
    this.directory = Directory_getInstance();
   }
   SubDirectory jinit_SubDirectory_0()
   {
      jinit_JObject_0();
      jfields_SubDirectory();
      {
      }
      return this;
   }
   virtual BasicArrayList search_2_FileFilterAbFile(JObject fileFilter, AbFile file)
   {
        return this.directory.search_3_FileFilterAbFileboolean(fileFilter, file, true);
   }
   virtual BasicArrayList search_1(AbFile file)
   {
        return this.directory.search_2_AbFileboolean(file, true);
   }
   virtual BasicArrayList search_2_StringAbFile(JString searchValue, AbFile file)
   {
        return this.directory.search_3_StringAbFileboolean(searchValue, file, true);
   }
   virtual BasicArrayList search_2_intAbFile(int level, AbFile file)
   {
        return this.directory.search_3_intAbFileboolean(level, file, true);
   }
};

SubDirectory SubDirectory_instance;

void SubDirectory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SubDirectory_instance = (SubDirectory { }).jinit_SubDirectory_0();
}

SubDirectory SubDirectory_getInstance()
{
        return (SubDirectory_jclinit(), SubDirectory_instance);
}

JString SubDirectory_toString1(BasicArrayList files)
{
      CommonSeps jtemp1;
        StringMaker stringBuffer;
        JString NEW_LINE;
        int size;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp1 = CommonSeps_getInstance();
        NEW_LINE = jtemp1.NEW_LINE;
        size = files.size();
        { int index; for (index = 0; index < size; index++) {
            AbFile file;
            file = ((AbFile)(files.get_(index)));
            stringBuffer.append(file.getPath());
            stringBuffer.append(NEW_LINE);
        } }
        return stringBuffer.toString();
}


