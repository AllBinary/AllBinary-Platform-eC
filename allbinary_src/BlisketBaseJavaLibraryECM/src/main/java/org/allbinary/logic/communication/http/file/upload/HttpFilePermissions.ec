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
// package org.allbinary.logic.communication.http.file.upload
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "AbFile"
import "BasicArrayListD"
import "BasicArrayList"
import "AbPath"
import "FileUploadData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicUserRoleFactory"

public class HttpFilePermissions : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   AbFile file;
   BasicArrayList userRoles;

   void jfields_HttpFilePermissions()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.userRoles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   HttpFilePermissions jinit_HttpFilePermissions_1(AbPath fullPath)
   {
      FileUploadData jtemp1;
      LogConfigTypeFactory jtemp2;
      BasicUserRoleFactory jtemp3;
      LogConfigTypeFactory jtemp4;
      jinit_JObject_0();
      jfields_HttpFilePermissions();
      {
        jtemp1 = FileUploadData_getInstance();
        this.file = AbFile_createAbFileFromAbPath((AbPath { }).jinit_AbPath_2(fullPath.toFileSystemString(), jtemp1.FILE_));
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEWERROR)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Loading Privileges: ")), JR_ofString(fullPath.toFileSystemString())), this, this.commonStrings.CONSTRUCTOR);
        }
        if (this.isFile()) {
            jtemp3 = BasicUserRoleFactory_getInstance();
            this.userRoles.add(jtemp3.ADMINISTRATOR);
        }
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEWERROR)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("User Roles: ")), JR_ofObject(this.userRoles)), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual bool isFile()
   {
        return this.file.isFile();
   }
   virtual BasicArrayList getUserRoles()
   {
        return this.userRoles;
   }
};


void HttpFilePermissions_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


