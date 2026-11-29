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
// package org.allbinary.business.advertisement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdvertisementInterface"
import "Money"
import "AdvertisementImageInterface"
import "AdvertisementProductInterface"
import "AdvertisementThumbnailInterface"
import "DisplayInBrowserContraintsInterface"

public class Advertisement : JObject
{
public:
   JString artist;
   JString artistLink;
   JString title;
   JString dateAdded;
   JString directory;
   JString framedLink;
   int rank;
   Money listPrice;
   Money ourPrice;
   JObject image;
   JObject product;
   JObject thumbnail;
   JObject displayInBrowserContraintsInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementInterface") || JObject::jimplements(jname);
   }
   Advertisement jinit_Advertisement_0()
   {
      jinit_JObject_0();
      {
        this.displayInBrowserContraintsInterface = null;
      }
      return this;
   }
   virtual JString getArtist()
   {
        return this.artist;
   }
   virtual void setArtist(JString artist)
   {
        this.artist = artist;
   }
   virtual JString getArtistLink()
   {
        return this.artistLink;
   }
   virtual void setArtistLink(JString artistLink)
   {
        this.artistLink = artistLink;
   }
   virtual JString getTitle()
   {
        return this.title;
   }
   virtual void setTitle(JString title)
   {
        this.title = title;
   }
   virtual JString getDateAdded()
   {
        return this.dateAdded;
   }
   virtual void setDateAdded(JString dateAdded)
   {
        this.dateAdded = dateAdded;
   }
   virtual JString getDirectory()
   {
        return this.directory;
   }
   virtual void setDirectory(JString directory)
   {
        this.directory = directory;
   }
   virtual JString getFramedLink()
   {
        return this.framedLink;
   }
   virtual void setFramedLink(JString framedLink)
   {
        this.framedLink = framedLink;
   }
   virtual Money getListPrice()
   {
        return this.listPrice;
   }
   virtual void setListPrice(Money listPrice)
   {
        this.listPrice = listPrice;
   }
   virtual Money getOurPrice()
   {
        return this.ourPrice;
   }
   virtual void setOurPrice(Money ourPrice)
   {
        this.ourPrice = ourPrice;
   }
   virtual int getRank()
   {
        return this.rank;
   }
   virtual void setRank(int rank)
   {
        this.rank = rank;
   }
   virtual JObject getImage()
   {
        return this.image;
   }
   virtual void setImage(JObject image)
   {
        this.image = image;
   }
   virtual JObject getProduct()
   {
        return this.product;
   }
   virtual void setProduct(JObject product)
   {
        this.product = product;
   }
   virtual JObject getThumbnail()
   {
        return this.thumbnail;
   }
   virtual void setThumbnail(JObject thumbnail)
   {
        this.thumbnail = thumbnail;
   }
   virtual JObject getDisplayInBrowserContraintsInterface()
   {
        return this.displayInBrowserContraintsInterface;
   }
};


void Advertisement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


