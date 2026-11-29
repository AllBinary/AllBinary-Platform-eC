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
import "SubDirectory"
import "AbFile"
import "BasicArrayList"
import "BasicArrayListD"
import "VisitorFileFilter"
import "DirectoryOrIncludeFileExtensionBooleanFileVisitor"
import "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor"
import "DirectoryBooleanFileVisitor"

public class FileListFetcher : JObject
{
public:
   SubDirectory subDirectory;

   void jfields_FileListFetcher()
   {
    this.subDirectory = SubDirectory_getInstance();
   }

   FileListFetcher jinit_FileListFetcher_0()
   {
      jinit_JObject_0();
      jfields_FileListFetcher();
      return this;
   }
   virtual BasicArrayList getFiles_1(JString path)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList files;
            files = this.subDirectory.search_1(AbFile_createAbFile(path));
            { BasicArrayList jreturnValue = files; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            e.printStackTrace();
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofObject(e))), JR_ofString(JR_lit("\nMsg: ")))), JR_ofString(e.getMessage()))));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        return null;
   }
   virtual BasicArrayList getFiles_2_StringStringA(JString path, JString * includeExtensions)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            BasicArrayList includeExtensionBasicArrayList;
            int size;
            VisitorFileFilter visitorFileFilter;
            BasicArrayList files;
            includeExtensionBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            size = JR_len(includeExtensions);
            { int index; for (index = 0; index < size; index++) {
                includeExtensionBasicArrayList.add(includeExtensions[index]);
            } }
            visitorFileFilter = (VisitorFileFilter { }).jinit_VisitorFileFilter_1((DirectoryOrIncludeFileExtensionBooleanFileVisitor { }).jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(includeExtensionBasicArrayList));
            files = this.subDirectory.search_2_FileFilterAbFile(visitorFileFilter, AbFile_createAbFile(path));
            { BasicArrayList jreturnValue = files; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            e.printStackTrace();
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofObject(e))), JR_ofString(JR_lit("\nMsg: ")))), JR_ofString(e.getMessage()))));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
        return null;
   }
   virtual BasicArrayList getFiles_2_StringString(JString path, JString includeExtension)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            BasicArrayList includeExtensionBasicArrayList;
            VisitorFileFilter visitorFileFilter;
            BasicArrayList files;
            includeExtensionBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            includeExtensionBasicArrayList.add(includeExtension);
            visitorFileFilter = (VisitorFileFilter { }).jinit_VisitorFileFilter_1((DirectoryOrIncludeFileExtensionBooleanFileVisitor { }).jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(includeExtensionBasicArrayList));
            files = this.subDirectory.search_2_FileFilterAbFile(visitorFileFilter, AbFile_createAbFile(path));
            { BasicArrayList jreturnValue = files; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            e.printStackTrace();
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofObject(e))), JR_ofString(JR_lit("\nMsg: ")))), JR_ofString(e.getMessage()))));
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
        return null;
   }
   virtual BasicArrayList getFiles_3(JString path, JString pathIncludes, JString includeExtension)
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            BasicArrayList includeExtensionBasicArrayList;
            VisitorFileFilter visitorFileFilter;
            BasicArrayList files;
            includeExtensionBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            includeExtensionBasicArrayList.add(includeExtension);
            visitorFileFilter = (VisitorFileFilter { }).jinit_VisitorFileFilter_1((DirectoryOrIncludeFileExtensionBooleanFileVisitor { }).jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2(includeExtensionBasicArrayList, pathIncludes));
            files = this.subDirectory.search_2_FileFilterAbFile(visitorFileFilter, AbFile_createAbFile(path));
            { BasicArrayList jreturnValue = files; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            e.printStackTrace();
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofObject(e))), JR_ofString(JR_lit("\nMsg: ")))), JR_ofString(e.getMessage()))));
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
        return null;
   }
   virtual BasicArrayList getTrackedFiles_2_StringStringA(JString path, JString * includeExtensions)
   {
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            BasicArrayList includeExtensionBasicArrayList;
            int size;
            VisitorFileFilter visitorFileFilter;
            BasicArrayList files;
            includeExtensionBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            size = JR_len(includeExtensions);
            { int index; for (index = 0; index < size; index++) {
                includeExtensionBasicArrayList.add(includeExtensions[index]);
            } }
            visitorFileFilter = (VisitorFileFilter { }).jinit_VisitorFileFilter_1((DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor { }).jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(includeExtensionBasicArrayList));
            files = this.subDirectory.search_2_FileFilterAbFile(visitorFileFilter, AbFile_createAbFile(path));
            { BasicArrayList jreturnValue = files; JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            e.printStackTrace();
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofObject(e))), JR_ofString(JR_lit("\nMsg: ")))), JR_ofString(e.getMessage()))));
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
        return null;
   }
   virtual BasicArrayList getTrackedFiles_2_StringString(JString path, JString includeExtension)
   {
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            BasicArrayList includeExtensionBasicArrayList;
            VisitorFileFilter visitorFileFilter;
            BasicArrayList files;
            includeExtensionBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            includeExtensionBasicArrayList.add(includeExtension);
            visitorFileFilter = (VisitorFileFilter { }).jinit_VisitorFileFilter_1((DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor { }).jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(includeExtensionBasicArrayList));
            files = this.subDirectory.search_2_FileFilterAbFile(visitorFileFilter, AbFile_createAbFile(path));
            { BasicArrayList jreturnValue = files; JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            e.printStackTrace();
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofObject(e))), JR_ofString(JR_lit("\nMsg: ")))), JR_ofString(e.getMessage()))));
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
        return null;
   }
   virtual BasicArrayList getDirectories(JString path)
   {
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            VisitorFileFilter visitorFileFilter;
            BasicArrayList files;
            visitorFileFilter = (VisitorFileFilter { }).jinit_VisitorFileFilter_1((DirectoryBooleanFileVisitor { }).jinit_DirectoryBooleanFileVisitor_0());
            files = this.subDirectory.search_2_FileFilterAbFile(visitorFileFilter, AbFile_createAbFile(path));
            { BasicArrayList jreturnValue = files; JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            e.printStackTrace();
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Error: ")), JR_ofObject(e))), JR_ofString(JR_lit("\nMsg: ")))), JR_ofString(e.getMessage()))));
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
        return null;
   }
};

FileListFetcher FileListFetcher_instance;

void FileListFetcher_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileListFetcher_instance = (FileListFetcher { }).jinit_FileListFetcher_0();
}

FileListFetcher FileListFetcher_getInstance()
{
        return (FileListFetcher_jclinit(), FileListFetcher_instance);
}


