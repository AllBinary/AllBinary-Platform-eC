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
// package org.allbinary.logic.io.file
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbFileInterface"
import "StringUtil"
import "File"
import "AbPath"
import "IOException"
import "URI"
import "FilenameFilter"
import "FileFilter"
import "TsUtil"

public class AbFile : JObject
{
public:
   File file;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AbFileInterface") || JObject::jimplements(jname);
   }
   AbFile jinit_AbFile_1(File file)
   {
      jinit_JObject_0();
      {
        this.file = file;
      }
      return this;
   }
   virtual File getFile()
   {
        return this.file;
   }
   virtual JString getName()
   {
        return this.file.getName();
   }
   virtual JString getParent()
   {
        return this.file.getParent();
   }
   virtual JObject getParentFile()
   {
        return this.file.getParentFile();
   }
   virtual JString getPath()
   {
        return this.file.getPath();
   }
   virtual bool isAbsolute()
   {
        return this.file.isAbsolute();
   }
   virtual JString getAbsolutePath()
   {
        return this.file.getAbsolutePath();
   }
   virtual JObject getAbsoluteFile()
   {
        return this.file.getAbsoluteFile();
   }
   virtual JString getCanonicalPath()
   {
        return this.file.getCanonicalPath();
   }
   virtual JObject getCanonicalFile()
   {
        return this.file.getCanonicalFile();
   }
   virtual URI toURI()
   {
        return this.file.toURI();
   }
   virtual bool canRead()
   {
        return this.file.canRead();
   }
   virtual bool canWrite()
   {
        return this.file.canWrite();
   }
   virtual bool exists()
   {
        return this.file.exists();
   }
   virtual bool isDirectory()
   {
        return this.file.isDirectory();
   }
   virtual bool isFile()
   {
        return this.file.isFile();
   }
   virtual bool isHidden()
   {
        return this.file.isHidden();
   }
   virtual int64 lastModified()
   {
        return this.file.lastModified();
   }
   virtual int64 length()
   {
        return ((int64) this.file.length());
   }
   virtual bool createNewFile()
   {
        return this.file.createNewFile();
   }
   virtual bool delete_()
   {
        return this.file.delete_();
   }
   virtual void deleteOnExit()
   {
        this.file.deleteOnExit();
   }
   virtual JString * list()
   {
        return this.file.list_0();
   }
   virtual JString * listWithFilter(JObject filter)
   {
        return this.file.list_1(filter);
   }
   virtual JObject * listFiles()
   {
        return ((JObject *)(this.file.listFiles_0()));
   }
   virtual JObject * listFilesFileNameFilter(JObject filter)
   {
        return ((JObject *)(this.file.listFiles_1(filter)));
   }
   virtual JObject * listFilesFileFilter(JObject filter)
   {
        return ((JObject *)(this.file.listFiles_1(filter)));
   }
   virtual bool mkdir()
   {
        return this.file.mkdir();
   }
   virtual bool mkdirs()
   {
        return this.file.mkdirs();
   }
   virtual bool renameTo(AbFile dest)
   {
        return this.file.renameTo(dest.getFile());
   }
   virtual bool setLastModified(int64 time)
   {
        return this.file.setLastModified(time);
   }
   virtual bool setReadOnly()
   {
        return this.file.setReadOnly();
   }
   virtual bool setWritable_2(bool writable, bool ownerOnly)
   {
        return this.file.setExecutable_2(writable, ownerOnly);
   }
   virtual bool setWritable_1(bool writable)
   {
        return this.file.setWritable_1(writable);
   }
   virtual bool setReadable_2(bool readable, bool ownerOnly)
   {
        return this.file.setReadable_2(readable, ownerOnly);
   }
   virtual bool setReadable_1(bool readable)
   {
        return this.file.setReadable_1(readable);
   }
   virtual bool setExecutable_2(bool executable, bool ownerOnly)
   {
        return this.file.setExecutable_2(executable, ownerOnly);
   }
   virtual bool setExecutable_1(bool executable)
   {
        return this.file.setExecutable_1(executable);
   }
   virtual bool canExecute()
   {
        return this.file.canExecute();
   }
   virtual int64 getTotalSpace()
   {
        return this.file.getTotalSpace();
   }
   virtual int64 getFreeSpace()
   {
        return this.file.getFreeSpace();
   }
   virtual int64 getUsableSpace()
   {
        return this.file.getUsableSpace();
   }
   virtual int compareTo(File pathname)
   {
        return this.file.compareTo(pathname);
   }
   virtual bool equals(JObject obj)
   {
      TsUtil jtemp6;
        jtemp6 = TsUtil_getInstance();
        return jtemp6.equalsNotstring(this.file, obj);
   }
   virtual int hashCode()
   {
        return this.file.hashCode();
   }
   virtual JString toString()
   {
        return this.file.toString();
   }
};

AbFile AbFile_NULL_FILE;

void AbFile_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    
   AbFile_NULL_FILE = AbFile_createAbFileFromRawPath(jtemp1.EMPTY_STRING);
}

AbFile AbFile_createAbFileWithChild(AbFile file, JString childPathName)
{
        return (AbFile { }).jinit_AbFile_1((File { }).jinit_File_2(file.getFile(), childPathName));
}

AbFile AbFile_createAbFile(JString filePath)
{
      AbPath jtemp2;
      StringUtil jtemp3;
        jtemp3 = StringUtil_getInstance();
        jtemp2 = (AbPath { }).jinit_AbPath_2(filePath, jtemp3.EMPTY_STRING);
        return (AbFile { }).jinit_AbFile_1((File { }).jinit_File_1(jtemp2.toFileSystemString()));
}

AbFile AbFile_createAbFilePathAndName(JString filePath, JString fileName)
{
      AbPath jtemp4;
      StringUtil jtemp5;
        jtemp5 = StringUtil_getInstance();
        jtemp4 = (AbPath { }).jinit_AbPath_2(filePath, jtemp5.EMPTY_STRING);
        return (AbFile { }).jinit_AbFile_1((File { }).jinit_File_2(jtemp4.toFileSystemString(), fileName));
}

AbFile AbFile_createAbFileFromAbPath(AbPath abPath)
{
        return (AbFile { }).jinit_AbFile_1((File { }).jinit_File_1(abPath.toFileSystemString()));
}

AbFile AbFile_createAbFileFromRawPath(JString filePath)
{
        return (AbFile { }).jinit_AbFile_1((File { }).jinit_File_1(filePath));
}


