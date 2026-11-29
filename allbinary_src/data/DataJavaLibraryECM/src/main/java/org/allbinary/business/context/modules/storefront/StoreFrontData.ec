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
// package org.allbinary.business.context.modules.storefront
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class StoreFrontData : JObject
{
public:
   JString CANCEL;
   JString SELECT;
   JString INSTALL;
   JString INSTALL_COMPLETE;
   JString NAME;
   JString CURRENTHOSTNAME;
   JString CURRENTHOSTNAMEPATH;
   JString CURRENTHOMEHOSTNAME;
   JString CURRENTHOMEHOSTNAMEPATH;
   JString HOMEHOSTNAME;
   JString HOMEHOSTNAMEPATH;
   JString HOSTNAME;
   JString HOSTNAMEPATH;
   JString TESTHOMEHOSTNAME;
   JString TESTHOMEHOSTNAMEPATH;
   JString TESTHOSTNAME;
   JString TESTHOSTNAMEPATH;
   JString IMAGEPATH;
   JString STATICPATH;
   JString CATEGORYPATH;
   JString INVENTORYCONTROL;
   JString CONFIGURATION;
   JString SUBSTORES;
   JString TAGLOCATION;
   JString PACKAGELOCATION;
   JString FTP;
   JString FTPPATH;
   JString FTPUSERNAME;
   JString FTPPASSWORD;
   JString TESTFTP;
   JString TESTFTPPATH;
   JString TESTFTPUSERNAME;
   JString TESTFTPPASSWORD;
   JString SELECTSTORENAME;

   void jfields_StoreFrontData()
   {
    this.CANCEL = JR_lit("Cancel Store Front");
    this.SELECT = JR_lit("Select Store Front");
    this.INSTALL = JR_lit("Install Store Front");
    this.INSTALL_COMPLETE = JR_lit("Install Store Front Complete");
    this.NAME = JR_lit("STOREFRONT_NAME");
    this.CURRENTHOSTNAME = JR_lit("STOREFRONT_CURRENTHOSTNAME");
    this.CURRENTHOSTNAMEPATH = JR_lit("STOREFRONT_CURRENTHOSTNAMEPATH");
    this.CURRENTHOMEHOSTNAME = JR_lit("STOREFRONT_CURRENTHOMEHOSTNAME");
    this.CURRENTHOMEHOSTNAMEPATH = JR_lit("STOREFRONT_CURRENTHOMEHOSTNAMEPATH");
    this.HOMEHOSTNAME = JR_lit("STOREFRONT_HOMEHOSTNAME");
    this.HOMEHOSTNAMEPATH = JR_lit("STOREFRONT_HOMEHOSTNAMEPATH");
    this.HOSTNAME = JR_lit("STOREFRONT_HOSTNAME");
    this.HOSTNAMEPATH = JR_lit("STOREFRONT_HOSTNAMEPATH");
    this.TESTHOMEHOSTNAME = JR_lit("STOREFRONT_TESTHOMEHOSTNAME");
    this.TESTHOMEHOSTNAMEPATH = JR_lit("STOREFRONT_TESTHOMEHOSTNAMEPATH");
    this.TESTHOSTNAME = JR_lit("STOREFRONT_TESTHOSTNAME");
    this.TESTHOSTNAMEPATH = JR_lit("STOREFRONT_TESTHOSTNAMEPATH");
    this.IMAGEPATH = JR_lit("STOREFRONT_IMAGEPATH");
    this.STATICPATH = JR_lit("STOREFRONT_STATICPATH");
    this.CATEGORYPATH = JR_lit("STOREFRONT_CATEGORYPATH");
    this.INVENTORYCONTROL = JR_lit("STOREFRONT_INVENTORYCONTROL");
    this.CONFIGURATION = JR_lit("STOREFRONT_CONFIGURATION");
    this.SUBSTORES = JR_lit("STOREFRONT_SUBSTORES");
    this.TAGLOCATION = JR_lit("STOREFRONT_TAGLOCATION");
    this.PACKAGELOCATION = JR_lit("STOREFRONT_PACKAGELOCATION");
    this.FTP = JR_lit("STOREFRONT_FTP");
    this.FTPPATH = JR_lit("STOREFRONT_FTPPATH");
    this.FTPUSERNAME = JR_lit("STOREFRONT_FTPUSERNAME");
    this.FTPPASSWORD = JR_lit("STOREFRONT_FTPPASSWORD");
    this.TESTFTP = JR_lit("STOREFRONT_TESTFTP");
    this.TESTFTPPATH = JR_lit("STOREFRONT_TESTFTPPATH");
    this.TESTFTPUSERNAME = JR_lit("STOREFRONT_TESTFTPUSERNAME");
    this.TESTFTPPASSWORD = JR_lit("STOREFRONT_TESTFTPPASSWORD");
    this.SELECTSTORENAME = JR_lit("STOREFRONT_SELECTSTORENAME");
   }

   StoreFrontData jinit_StoreFrontData_0()
   {
      jinit_JObject_0();
      jfields_StoreFrontData();
      return this;
   }
};

StoreFrontData StoreFrontData_instance;

void StoreFrontData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreFrontData_instance = (StoreFrontData { }).jinit_StoreFrontData_0();
}

StoreFrontData StoreFrontData_getInstance()
{
        return (StoreFrontData_jclinit(), StoreFrontData_instance);
}


