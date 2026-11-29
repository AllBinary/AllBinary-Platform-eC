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
// package org.allbinary.business.context.modules.storefronts
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicStoreFrontInterface"
import "StoreFrontData"
import "UserData"
import "EntryData"
import "HashMap"
import "URLGLOBALS"
import "Tokenizer"
import "CommonSeps"
import "BasicArrayListD"
import "BasicArrayList"

public class BasicStoreFront : JObject
{
public:
   JString name;
   JString userName;
   JString basketName;
   JString homeHostName;
   JString homeHostNamePath;
   JString hostName;
   JString hostNamePath;
   JString testHomeHostName;
   JString testHomeHostNamePath;
   JString testHostName;
   JString testHostNamePath;
   JString imagePath;
   JString staticPath;
   JString categoryPath;
   JString inventoryControl;
   JString subStores;
   JString tagLocation;
   JString packageLocation;
   JString ftp;
   JString ftpPath;
   JString ftpUserName;
   JString ftpPassword;
   JString testFtp;
   JString testFtpPath;
   JString testFtpUserName;
   JString testFtpPassword;
   JString timeCreated;
   JString lastModified;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BasicStoreFrontInterface") || JObject::jimplements(jname);
   }
   BasicStoreFront jinit_BasicStoreFront_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   BasicStoreFront jinit_BasicStoreFront_1(HashMap storeHashMap)
   {
      EntryData jtemp1;
      EntryData jtemp2;
      jinit_JObject_0();
      {
        StoreFrontData storeFrontData;
        storeFrontData = StoreFrontData_getInstance();
        this.name = ((JString)(storeHashMap.get_(storeFrontData.NAME)));
        this.userName = ((JString)(storeHashMap.get_((UserData_jclinit(), UserData_USERNAME))));
        this.basketName = ((JString)(storeHashMap.get_(storeFrontData.NAME)));
        this.homeHostName = ((JString)(storeHashMap.get_(storeFrontData.HOMEHOSTNAME)));
        this.homeHostNamePath = ((JString)(storeHashMap.get_(storeFrontData.HOMEHOSTNAMEPATH)));
        this.hostName = ((JString)(storeHashMap.get_(storeFrontData.HOSTNAME)));
        this.hostNamePath = ((JString)(storeHashMap.get_(storeFrontData.HOSTNAMEPATH)));
        this.testHomeHostName = ((JString)(storeHashMap.get_(storeFrontData.TESTHOMEHOSTNAME)));
        this.testHomeHostNamePath = ((JString)(storeHashMap.get_(storeFrontData.TESTHOMEHOSTNAMEPATH)));
        this.testHostName = ((JString)(storeHashMap.get_(storeFrontData.TESTHOSTNAME)));
        this.testHostNamePath = ((JString)(storeHashMap.get_(storeFrontData.TESTHOSTNAMEPATH)));
        this.imagePath = ((JString)(storeHashMap.get_(storeFrontData.IMAGEPATH)));
        this.staticPath = ((JString)(storeHashMap.get_(storeFrontData.STATICPATH)));
        this.categoryPath = ((JString)(storeHashMap.get_(storeFrontData.CATEGORYPATH)));
        this.inventoryControl = ((JString)(storeHashMap.get_(storeFrontData.INVENTORYCONTROL)));
        this.subStores = ((JString)(storeHashMap.get_(storeFrontData.SUBSTORES)));
        this.tagLocation = ((JString)(storeHashMap.get_(storeFrontData.TAGLOCATION)));
        this.packageLocation = ((JString)(storeHashMap.get_(storeFrontData.PACKAGELOCATION)));
        this.ftp = ((JString)(storeHashMap.get_(storeFrontData.FTP)));
        this.ftpPath = ((JString)(storeHashMap.get_(storeFrontData.FTPPATH)));
        this.ftpUserName = ((JString)(storeHashMap.get_(storeFrontData.FTPUSERNAME)));
        this.ftpPassword = ((JString)(storeHashMap.get_(storeFrontData.FTPPASSWORD)));
        this.testFtp = ((JString)(storeHashMap.get_(storeFrontData.TESTFTP)));
        this.testFtpPath = ((JString)(storeHashMap.get_(storeFrontData.TESTFTPPATH)));
        this.testFtpUserName = ((JString)(storeHashMap.get_(storeFrontData.TESTFTPUSERNAME)));
        this.testFtpPassword = ((JString)(storeHashMap.get_(storeFrontData.TESTFTPPASSWORD)));
        jtemp1 = EntryData_getInstance();
        this.timeCreated = ((JString)(storeHashMap.get_(jtemp1.TIMECREATED)));
        jtemp2 = EntryData_getInstance();
        this.lastModified = ((JString)(storeHashMap.get_(jtemp2.LASTMODIFIED)));
      }
      return this;
   }
   virtual JString getTestHtmlPath()
   {
        return URLGLOBALS_getTestHtmlPath() + this.getCurrentHostNamePath();
   }
   virtual JString getCurrentHostName()
   {
        JString location;
        location = null;
        if (URLGLOBALS_isTestingMode()) {
            location = this.getTestHostName();
        } else {
            location = this.getHostName();
        }
        return location;
   }
   virtual JString getCurrentHostNamePath()
   {
        JString location;
        location = null;
        if (URLGLOBALS_isTestingMode()) {
            location = this.getTestHostNamePath();
        } else {
            location = this.getHostNamePath();
        }
        return location;
   }
   virtual JString getCurrentHomeHostName()
   {
        JString location;
        location = null;
        if (URLGLOBALS_isTestingMode()) {
            location = this.getTestHomeHostName();
        } else {
            location = this.getHomeHostName();
        }
        return location;
   }
   virtual JString getCurrentHomeHostNamePath()
   {
        JString location;
        location = null;
        if (URLGLOBALS_isTestingMode()) {
            location = this.getTestHomeHostNamePath();
        } else {
            location = this.getHomeHostNamePath();
        }
        return location;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getUserName()
   {
        return this.userName;
   }
   virtual JString getBasketName()
   {
        return this.basketName;
   }
   virtual JString getHomeHostName()
   {
        return this.homeHostName;
   }
   virtual JString getHomeHostNamePath()
   {
        return this.homeHostNamePath;
   }
   virtual JString getHostName()
   {
        return this.hostName;
   }
   virtual JString getHostNamePath()
   {
        return this.hostNamePath;
   }
   virtual JString getTestHomeHostName()
   {
        return this.testHomeHostName;
   }
   virtual JString getTestHomeHostNamePath()
   {
        return this.testHomeHostNamePath;
   }
   virtual JString getTestHostName()
   {
        return this.testHostName;
   }
   virtual JString getTestHostNamePath()
   {
        return this.testHostNamePath;
   }
   virtual JString getStaticPath()
   {
        return this.staticPath;
   }
   virtual JString getCategoryPath()
   {
        return this.categoryPath;
   }
   virtual JString getInventoryControl()
   {
        return this.inventoryControl;
   }
   virtual BasicArrayList getSubStores()
   {
      CommonSeps jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Tokenizer tokenizer;
            BasicArrayList subStoreVector;
            jtemp3 = CommonSeps_getInstance();
            tokenizer = (Tokenizer { }).jinit_Tokenizer_1(jtemp3.SEMICOLON);
            subStoreVector = tokenizer.getTokensFromString(this.subStores, (BasicArrayListD { }).jinit_BasicArrayListD_0());
            { BasicArrayList jreturnValue = subStoreVector; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getTagLocation()
   {
        return this.tagLocation;
   }
   virtual JString getPackageLocation()
   {
        return this.packageLocation;
   }
   virtual JString getFtp()
   {
        return this.ftp;
   }
   virtual JString getFtpUserName()
   {
        return this.ftpUserName;
   }
   virtual JString getFtpPassword()
   {
        return this.ftpPassword;
   }
   virtual JString getTestFtp()
   {
        return this.testFtp;
   }
   virtual JString getTestFtpUserName()
   {
        return this.testFtpUserName;
   }
   virtual JString getTestFtpPassword()
   {
        return this.testFtpPassword;
   }
   virtual JString getFtpPath()
   {
        return this.ftpPath;
   }
   virtual JString getTestFtpPath()
   {
        return this.testFtpPath;
   }
   virtual JString getTimeCreated()
   {
        return this.timeCreated;
   }
   virtual JString getLastModified()
   {
        return this.lastModified;
   }
};


void BasicStoreFront_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


