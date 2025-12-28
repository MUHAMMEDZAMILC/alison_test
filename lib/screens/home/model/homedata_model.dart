// To parse this JSON data, do
//
//     final homedataModel = homedataModelFromJson(jsonString);

import 'dart:convert';

HomedataModel homedataModelFromJson(String str) => HomedataModel.fromJson(json.decode(str));

String homedataModelToJson(HomedataModel data) => json.encode(data.toJson());

class HomedataModel {
    int? success;
    String? message;
    List<BannerModel>? banner1;
    List<BannerModel>? banner2;
    List<BannerModel>? banner3;
    List<BannerModel>? banner4;
    List<BannerModel>? banner5;
    List<BestSeller>? recentviews;
    List<BestSeller>? ourProducts;
    List<BestSeller>? suggestedProducts;
    List<BestSeller>? bestSeller;
    List<BestSeller>? flashSail;
    List<BestSeller>? newarrivals;
    List<CategoryElement>? categories;
    List<Featuredbrand>? featuredbrands;
    int? cartcount;
    dynamic wishlistcount;
    Currency? currency;
    int? notificationCount;

    HomedataModel({
        this.success,
        this.message,
        this.banner1,
        this.banner2,
        this.banner3,
        this.banner4,
        this.banner5,
        this.recentviews,
        this.ourProducts,
        this.suggestedProducts,
        this.bestSeller,
        this.flashSail,
        this.newarrivals,
        this.categories,
        this.featuredbrands,
        this.cartcount,
        this.wishlistcount,
        this.currency,
        this.notificationCount,
    });

    factory HomedataModel.fromJson(Map<String, dynamic> json) => HomedataModel(
        success: json["success"],
        message: json["message"],
        banner1: json["banner1"] == null ? [] : List<BannerModel>.from(json["banner1"]!.map((x) => BannerModel.fromJson(x))),
        banner2: json["banner2"] == null ? [] : List<BannerModel>.from(json["banner2"]!.map((x) => BannerModel.fromJson(x))),
        banner3: json["banner3"] == null ? [] : List<BannerModel>.from(json["banner3"]!.map((x) => BannerModel.fromJson(x))),
        banner4: json["banner4"] == null ? [] : List<BannerModel>.from(json["banner4"]!.map((x) => BannerModel.fromJson(x))),
        banner5: json["banner5"] == null ? [] : List<BannerModel>.from(json["banner5"]!.map((x) => BannerModel.fromJson(x))),
        recentviews: json["recentviews"] == null ? [] : List<BestSeller>.from(json["recentviews"]!.map((x) => BestSeller.fromJson(x))),
        ourProducts: json["our_products"] == null ? [] : List<BestSeller>.from(json["our_products"]!.map((x) => BestSeller.fromJson(x))),
        suggestedProducts: json["suggested_products"] == null ? [] : List<BestSeller>.from(json["suggested_products"]!.map((x) => BestSeller.fromJson(x))),
        bestSeller: json["best_seller"] == null ? [] : List<BestSeller>.from(json["best_seller"]!.map((x) => BestSeller.fromJson(x))),
        flashSail: json["flash_sail"] == null ? [] : List<BestSeller>.from(json["flash_sail"]!.map((x) => BestSeller.fromJson(x))),
        newarrivals: json["newarrivals"] == null ? [] : List<BestSeller>.from(json["newarrivals"]!.map((x) => BestSeller.fromJson(x))),
        categories: json["categories"] == null ? [] : List<CategoryElement>.from(json["categories"]!.map((x) => CategoryElement.fromJson(x))),
        featuredbrands: json["featuredbrands"] == null ? [] : List<Featuredbrand>.from(json["featuredbrands"]!.map((x) => Featuredbrand.fromJson(x))),
        cartcount: json["cartcount"],
        wishlistcount: json["wishlistcount"],
        currency: json["currency"] == null ? null : Currency.fromJson(json["currency"]),
        notificationCount: json["notification_count"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "banner1": banner1 == null ? [] : List<dynamic>.from(banner1!.map((x) => x.toJson())),
        "banner2": banner2 == null ? [] : List<dynamic>.from(banner2!.map((x) => x.toJson())),
        "banner3": banner3 == null ? [] : List<dynamic>.from(banner3!.map((x) => x.toJson())),
        "banner4": banner4 == null ? [] : List<dynamic>.from(banner4!.map((x) => x)),
        "banner5": banner5 == null ? [] : List<dynamic>.from(banner5!.map((x) => x)),
        "recentviews": recentviews == null ? [] : List<dynamic>.from(recentviews!.map((x) => x.toJson())),
        "our_products": ourProducts == null ? [] : List<dynamic>.from(ourProducts!.map((x) => x.toJson())),
        "suggested_products": suggestedProducts == null ? [] : List<dynamic>.from(suggestedProducts!.map((x) => x.toJson())),
        "best_seller": bestSeller == null ? [] : List<dynamic>.from(bestSeller!.map((x) => x.toJson())),
        "flash_sail": flashSail == null ? [] : List<dynamic>.from(flashSail!.map((x) => x.toJson())),
        "newarrivals": newarrivals == null ? [] : List<dynamic>.from(newarrivals!.map((x) => x.toJson())),
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "featuredbrands": featuredbrands == null ? [] : List<dynamic>.from(featuredbrands!.map((x) => x.toJson())),
        "cartcount": cartcount,
        "wishlistcount": wishlistcount,
        "currency": currency?.toJson(),
        "notification_count": notificationCount,
    };
}

class BannerModel {
    int? id;
    int? linkType;
    String? linkValue;
    String? image;
    dynamic video;
    String? title;
    String? subTitle;
    String? buttonText;
    dynamic logo;

    BannerModel({
        this.id,
        this.linkType,
        this.linkValue,
        this.image,
        this.video,
        this.title,
        this.subTitle,
        this.buttonText,
        this.logo,
    });

    factory BannerModel.fromJson(Map<String, dynamic> json) => BannerModel(
        id: json["id"],
        linkType: json["link_type"],
        linkValue: json["link_value"],
        image: json["image"],
        video: json["video"],
        title: json["title"],
        subTitle: json["sub_title"],
        buttonText: json["button_text"],
        logo: json["logo"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "link_type": linkType,
        "link_value": linkValue,
        "image": image,
        "video": video,
        "title": title,
        "sub_title": subTitle,
        "button_text": buttonText,
        "logo": logo,
    };
}

class BestSeller {
    int? productId;
    String? slug;
    String? code;
    String? homeImg;
    String? name;
    dynamic isGender;
    String? category;
    String? store;
    String? storeslug;
    String? manufacturer;
    String? symbolLeft;
    String? symbolRight;
    String? stock;
    int? minQty;
    String? oldprice;
    String? price;
    String? quantity;
    String? image;
    int? cart;
    int? wishlist;

    BestSeller({
        this.productId,
        this.slug,
        this.code,
        this.homeImg,
        this.name,
        this.isGender,
        this.category,
        this.store,
        this.storeslug,
        this.manufacturer,
        this.symbolLeft,
        this.symbolRight,
        this.stock,
        this.minQty,
        this.oldprice,
        this.price,
        this.quantity,
        this.image,
        this.cart,
        this.wishlist,
    });

    factory BestSeller.fromJson(Map<String, dynamic> json) => BestSeller(
        productId: json["productId"],
        slug: json["slug"],
        code: json["code"],
        homeImg: json["home_img"],
        name: json["name"],
        isGender: json["is_gender"],
        category: json["category"],
        store: json["store"],
        storeslug: json["storeslug"],
        manufacturer: json["manufacturer"],
        symbolLeft: json["symbol_left"],
        symbolRight: json["symbol_right"],
        stock: json["stock"],
        minQty: json["min_qty"],
        oldprice: json["oldprice"],
        price: json["price"],
        quantity: json["quantity"],
        image: json["image"],
        cart: json["cart"],
        wishlist: json["wishlist"],
    );

    Map<String, dynamic> toJson() => {
        "productId": productId,
        "slug": slug,
        "code": code,
        "home_img": homeImg,
        "name": name,
        "is_gender": isGender,
        "category": category,
        "store": store,
        "storeslug": storeslug,
        "manufacturer": manufacturer,
        "symbol_left": symbolLeft,
        "symbol_right": symbolRight,
        "stock": stock,
        "min_qty": minQty,
        "oldprice": oldprice,
        "price": price,
        "quantity": quantity,
        "image": image,
        "cart": cart,
        "wishlist": wishlist,
    };
}



class CategoryElement {
    Featuredbrand? category;
    List<dynamic>? subcategory;

    CategoryElement({
        this.category,
        this.subcategory,
    });

    factory CategoryElement.fromJson(Map<String, dynamic> json) => CategoryElement(
        category: json["category"] == null ? null : Featuredbrand.fromJson(json["category"]),
        subcategory: json["subcategory"] == null ? [] : List<dynamic>.from(json["subcategory"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "category": category?.toJson(),
        "subcategory": subcategory == null ? [] : List<dynamic>.from(subcategory!.map((x) => x)),
    };
}

class Featuredbrand {
    int? id;
    String? slug;
    String? image;
    String? name;
    String? description;

    Featuredbrand({
        this.id,
        this.slug,
        this.image,
        this.name,
        this.description,
    });

    factory Featuredbrand.fromJson(Map<String, dynamic> json) => Featuredbrand(
        id: json["id"],
        slug: json["slug"],
        image: json["image"],
        name: json["name"],
        description: json["description"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "slug": slug,
        "image": image,
        "name": name,
        "description": description,
    };
}

class Currency {
    String? name;
    String? code;
    String? symbolLeft;
    String? symbolRight;
    String? value;
    String? currency;
    int? isDefault;
    int? status;

    Currency({
        this.name,
        this.code,
        this.symbolLeft,
        this.symbolRight,
        this.value,
        this.currency,
        this.isDefault,
        this.status,
    });

    factory Currency.fromJson(Map<String, dynamic> json) => Currency(
        name: json["name"],
        code: json["code"],
        symbolLeft: json["symbol_left"],
        symbolRight: json["symbol_right"],
        value: json["value"],
        currency: json["currency"],
        isDefault: json["is_default"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "code": code,
        "symbol_left": symbolLeft,
        "symbol_right": symbolRight,
        "value": value,
        "currency": currency,
        "is_default": isDefault,
        "status": status,
    };
}

