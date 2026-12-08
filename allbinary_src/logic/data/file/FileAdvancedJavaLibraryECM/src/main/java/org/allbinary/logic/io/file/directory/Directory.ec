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
import "AbPath"
import "FileFactory"
import "AbFile"
import "PreLogUtil"
import "BasicArrayList"
import "FileFilter"
import "BasicArrayListD"
import "FileWrapperUtil"

public class Directory : JObject
{
public:
   Directory jinit_Directory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual bool create_1_AbPath(AbPath directoryAbPath)
   {
        return this.create_1_String(directoryAbPath.toFileSystemString());
   }
   virtual void remove_1_AbPath(AbPath existingDirectoryAbPath)
   {
        this.remove_1_String(existingDirectoryAbPath.toFileSystemString());
   }
   bool create_1_String(JString directory)
   {
      FileFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbFile directoryFile;
            jtemp1 = FileFactory_getInstance();
            directoryFile = jtemp1.getInstance1(directory);
            if (!directoryFile.isDirectory()) {
                PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Creating Directories: ")), JR_ofString(directory)), this, JR_lit("create"));
                if (!directoryFile.mkdirs()) {
                    { bool jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            }
            { bool jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_putOE(JR_concat(JR_ofString(JR_lit("Error Creating Directories: ")), JR_ofString(directory)), this, JR_lit("create"), e);
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void remove_1_String(JString existingDirectory)
   {
      FileFactory jtemp2;
        AbFile existingDirectoryFile;
        jtemp2 = FileFactory_getInstance();
        existingDirectoryFile = jtemp2.getInstance1(existingDirectory);
        if (existingDirectoryFile.isDirectory()) {
            
            if (JR_len(existingDirectoryFile.list()) > 0) {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Did not remove category: ")), JR_ofString(existingDirectory))), JR_ofString(JR_lit(" because files exist")))));
            } else if (existingDirectoryFile.delete_()) {
                PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Successfully Removed: ")), JR_ofString(existingDirectory)), JR_lit("Directory"), JR_lit("remove"));
            }
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Category Directory Is Missing:")), JR_ofString(existingDirectory))));
        }
   }
   virtual BasicArrayList search_2_FileFilterAbFile(JObject fileFilter, AbFile file)
   {
        return this.search_3_FileFilterAbFileboolean(fileFilter, file, false);
   }
   virtual BasicArrayList search_3_FileFilterAbFileboolean(JObject fileFilter, AbFile file, bool isRecursiveSearch)
   {
        BasicArrayList fileList;
        BasicArrayList recursiveFileList;
        fileList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        recursiveFileList = null;
        if (file.isDirectory()) {
            JObject * fileArray;
            AbFile * files;
            int size;
            fileArray = file.listFilesFileFilter(fileFilter);
            if (fileArray == null) {
                return fileList;
            }
            files = FileWrapperUtil_wrapFiles((void *)(fileArray));
            if (files == null) {
                return fileList;
            }
            size = JR_len(files);
            { int index; for (index = 0; index < size; index++) {
                fileList.add(files[index]);
                if (isRecursiveSearch) {
                    recursiveFileList = this.search_3_FileFilterAbFileboolean(fileFilter, files[index], isRecursiveSearch);
                    fileList.addAllList(recursiveFileList);
                }
            } }
        }
        return fileList;
   }
   virtual BasicArrayList search_1(AbFile file)
   {
        return this.search_2_AbFileboolean(file, false);
   }
   virtual BasicArrayList search_2_AbFileboolean(AbFile file, bool isRecursiveSearch)
   {
        BasicArrayList fileList;
        BasicArrayList recursiveFileList;
        fileList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        recursiveFileList = null;
        if (file.isDirectory()) {
            JObject * fileArray;
            AbFile * files;
            fileArray = file.listFiles();
            if (fileArray == null) {
                return fileList;
            }
            files = FileWrapperUtil_wrapFiles((void *)(fileArray));
            if (files == null) {
                return fileList;
            }
            { int index; for (index = 0; index < JR_len(files); index++) {
                fileList.add(files[index]);
                if (isRecursiveSearch) {
                    recursiveFileList = this.search_2_AbFileboolean(files[index], isRecursiveSearch);
                    fileList.addAllList(recursiveFileList);
                }
            } }
        }
        return fileList;
   }
   virtual BasicArrayList search_2_StringAbFile(JString searchValue, AbFile file)
   {
        return this.search_3_StringAbFileboolean(searchValue, file, false);
   }
   virtual BasicArrayList search_3_StringAbFileboolean(JString searchValue, AbFile file, bool isRecursiveSearch)
   {
      JString jtemp4;
      AbFile jtemp5;
        BasicArrayList fileList;
        BasicArrayList recursiveFileList;
        fileList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        recursiveFileList = null;
        if (file.isDirectory()) {
            JObject * fileArray;
            AbFile * files;
            fileArray = file.listFiles();
            if (fileArray == null) {
                return fileList;
            }
            files = FileWrapperUtil_wrapFiles((void *)(fileArray));
            if (files == null) {
                return fileList;
            }
            { int index; for (index = 0; index < JR_len(files); index++) {
                jtemp5 = files[index];
                jtemp4 = jtemp5.getPath();
                if (jtemp4.indexOf_1(searchValue) >= 0) {
                    fileList.add(files[index]);
                }
                if (isRecursiveSearch) {
                    recursiveFileList = this.search_3_StringAbFileboolean(searchValue, files[index], isRecursiveSearch);
                    fileList.addAllList(recursiveFileList);
                }
            } }
        }
        return fileList;
   }
   virtual BasicArrayList search_2_intAbFile(int level, AbFile file)
   {
        return this.search_3_intAbFileboolean(level, file, false);
   }
   virtual BasicArrayList search_3_intAbFileboolean(int level, AbFile file, bool isRecursiveSearch)
   {
        BasicArrayList fileList;
        BasicArrayList recursiveFileList;
        fileList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        recursiveFileList = null;
        if (file.isDirectory()) {
            JObject * fileArray;
            AbFile * files;
            fileArray = file.listFiles();
            if (fileArray == null) {
                return fileList;
            }
            files = FileWrapperUtil_wrapFiles((void *)(fileArray));
            if (files == null) {
                return fileList;
            }
            { int index; for (index = 0; index < JR_len(files); index++) {
                fileList.add(files[index]);
                if (level <= 0) {
                    return fileList;
                }
                recursiveFileList = this.search_3_intAbFileboolean(level - 1, files[index], isRecursiveSearch);
                fileList.addAllList(recursiveFileList);
            } }
        }
        return fileList;
   }
};

Directory Directory_instance;

void Directory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Directory_instance = (Directory { }).jinit_Directory_0();
}

Directory Directory_getInstance()
{
        return (Directory_jclinit(), Directory_instance);
}


