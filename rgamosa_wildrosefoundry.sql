-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 12, 2025 at 05:48 PM
-- Server version: 8.4.7
-- PHP Version: 8.4.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rgamosa_wildrosefoundry`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `name` varchar(125) COLLATE utf8mb3_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`) VALUES
(1, 'Ceramics', 'Handmade ceramic drinkware, tableware and decor.'),
(2, 'Wood Goods', 'Handcrafted wood kitchen and home items.'),
(3, 'Textiles', 'Linen and fabric goods for kitchen and home.'),
(4, 'Leather Goods', 'Leather accessories, bags and small goods.'),
(5, 'Home Fragrance', 'Candles, diffusers, wax melts and room sprays.'),
(6, 'Bath & Body', 'Soaps, bath soaks and skincare items.'),
(7, 'Kitchen & Dining', 'Tableware, serveware, and kitchen linens for everyday use.'),
(8, 'Home Decor & Gifts', 'Decorative and giftable items for the home.');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int NOT NULL,
  `first` varchar(35) COLLATE utf8mb3_unicode_ci NOT NULL,
  `last` varchar(60) COLLATE utf8mb3_unicode_ci NOT NULL,
  `phone` bigint NOT NULL,
  `email` varchar(128) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `first`, `last`, `phone`, `email`) VALUES
(1, 'Pink', 'Spring', 3324356767, 'pinkkk@spring.com'),
(2, 'Hotch', 'Kiss', 7882093322, 'hkiss@hotmail.com'),
(3, 'Hotch', 'Kiss', 7882093322, 'hkiss@hotmail.com'),
(4, 'Hotch', 'Kiss', 7882093322, 'hkiss@hotmail.com'),
(5, 'Hotch', 'Kiss', 3420042121, 'hkiss@hotmail.com'),
(6, 'Bella', 'Boo', 3028872626, 'booboo@me.com'),
(7, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(8, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(9, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(10, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(11, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(12, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(13, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(14, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(15, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(16, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(17, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(18, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(19, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(20, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(21, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(22, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(23, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(24, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(25, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(26, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(27, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(28, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(29, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(30, 'Bella', 'Boo', 3112341232, 'booboo@me.com'),
(31, 'Sue', 'Mi', 3224566777, 'misuesoup@me.com'),
(32, 'Sue', 'Mi', 3224566777, 'misuesoup@me.com'),
(33, 'Nicole', 'Bugarin', 5879171490, 'bugarinnicole9@gmail.com'),
(34, 'Nicole', 'Bugarin', 5879171490, 'bugarinnicole9@gmail.com'),
(35, 'Gigi', 'Gorg', 3029992212, 'gorgigi@me.com'),
(36, 'Gigi', 'Gorg', 3029992212, 'gorgigi@me.com'),
(37, 'Han', 'Nah', 2094435656, 'nahnahnah@nah.com'),
(38, 'Jean', 'Blue', 7085576868, 'bluejeans@dot.com'),
(39, 'Roland', 'Agiaye', 7096312504, 'rolandagiaye15@gmail.com'),
(40, 'Air', 'Pod', 2098899303, 'airpod@ornge.com');

-- --------------------------------------------------------

--
-- Table structure for table `orders_products`
--

CREATE TABLE `orders_products` (
  `id` int NOT NULL,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `variant_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `orders_products`
--

INSERT INTO `orders_products` (`id`, `order_id`, `product_id`, `variant_id`) VALUES
(1, 7, 9, NULL),
(2, 7, 19, 36),
(3, 31, 6, 16),
(4, 35, 16, NULL),
(5, 35, 37, 93),
(6, 35, 1, 3),
(7, 35, 13, NULL),
(8, 37, 7, 21),
(9, 37, 5, 15),
(10, 38, 3, NULL),
(11, 38, 1, 4),
(12, 39, 1, 2),
(13, 40, 20, 39);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `name` varchar(300) COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` varchar(300) COLLATE utf8mb3_unicode_ci NOT NULL,
  `price` decimal(5,2) NOT NULL,
  `description` text COLLATE utf8mb3_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `image_alt` varchar(300) COLLATE utf8mb3_unicode_ci NOT NULL,
  `vendor_id` int NOT NULL,
  `feature` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `price`, `description`, `image`, `image_alt`, `vendor_id`, `feature`) VALUES
(1, '12oz Mug', 'pcc-mug-12oz', 38.00, 'Hand-thrown 12oz ceramic mug in multiple glaze colours.', 'pcc-mug-12-river.avif', 'A product photo of 12oz Mug from Prairie Clay Co..', 1, 0),
(2, '16oz Mug', 'pcc-mug-16oz', 44.00, 'Larger 16oz ceramic mug, perfect for big coffees or tea.', 'pcc-mug-16-river.avif', 'A product photo of 16oz Mug from Prairie Clay Co..', 1, 0),
(3, 'Ceramic Tumbler', 'pcc-tumbler', 32.00, 'Wheel-thrown ceramic tumbler in Ember glaze.', 'pcc-tumbler-ember.avif', 'A product photo of Ceramic Tumbler from Prairie Clay Co..', 1, 0),
(4, 'Cereal Bowl', 'pcc-bowl-cereal', 36.00, 'Medium ceramic bowl for cereal, soups or salads.', 'pcc-bowl-cereal-river.avif', 'A product photo of Cereal Bowl from Prairie Clay Co..', 1, 0),
(5, 'Small Planter', 'pcc-planter-small', 28.00, 'Small ceramic planter with drainage hole and matching glaze saucer.', 'pcc-planter-small-sand.avif', 'A product photo of Small Planter from Prairie Clay Co..', 1, 1),
(6, 'Medium Planter', 'pcc-planter-medium', 36.00, 'Medium ceramic planter for desk or windowsill greenery.', 'pcc-planter-medium-sand.avif', 'A product photo of Medium Planter from Prairie Clay Co..', 1, 0),
(7, 'Dinner Plate', 'pcc-plate-dinner', 40.00, 'Handmade ceramic dinner plate with subtle rim and matte glaze.', 'pcc-plate-dinner-river.avif', 'A product photo of Dinner Plate from Prairie Clay Co..', 1, 0),
(8, 'Ceramic Serving Platter', 'pcc-platter-serving', 48.00, 'Handmade ceramic serving platter in Prairie Clay Co. signature glazes.', 'pcc-platter-river.avif', 'A product photo of Ceramic Serving Platter from Prairie Clay Co..', 1, 0),
(9, 'Pour-over Coffee Cone', 'pcc-pourover', 46.00, 'Cone-style pour-over dripper in Ash glaze, sized for standard filters.', 'pcc-pourover-ash.avif', 'A product photo of Pour-over Coffee Cone from Prairie Clay Co..', 1, 0),
(10, 'Tall Vase', 'pcc-vase-tall', 52.00, 'Tall ceramic vase in warm terracotta glaze.', 'pcc-vase-tall-terracotta.avif', 'A product photo of Tall Vase from Prairie Clay Co..', 1, 0),
(11, 'Maple Cutting Board', 'brw-board-maple', 47.99, 'Rectangular maple cutting board with softened edges.', 'brw-board-maple.avif', 'A product photo of Maple Cutting Board from Bow River Woodworks.', 2, 0),
(12, 'Walnut Serving Tray with Gold Handles', 'brw-tray-walnut-gold', 71.99, 'Walnut serving tray with elegant gold metal handles.', 'brw-tray-handles-walnut.avif', 'A product photo of Walnut Serving Tray with Gold Handles from Bow River Woodworks.', 2, 0),
(13, 'Two-tone Serving Board', 'brw-board-twotone', 58.99, 'Laminated two-tone wood serving board for cheese or appetizers.', 'brw-serving-board-twotone.avif', 'A product photo of Two-tone Serving Board from Bow River Woodworks.', 2, 0),
(14, 'Walnut Cheese Board', 'brw-cheese-board-walnut', 44.99, 'Dark walnut cheese board with chamfered edges.', 'brw-cheese-board-walnut.avif', 'A product photo of Walnut Cheese Board from Bow River Woodworks.', 2, 0),
(15, 'Rolling Pin', 'brw-rolling-pin', 36.99, 'Solid wood rolling pin with turned handles, dusted with flour.', 'brw-rolling-pin.avif', 'A product photo of Rolling Pin from Bow River Woodworks.', 2, 0),
(16, 'Wood Coaster Set (4)', 'brw-coasters', 28.99, 'Set of four round wood coasters with visible grain.', 'brw-coasters-set.avif', 'A product photo of Wood Coaster Set (4) from Bow River Woodworks.', 2, 0),
(17, 'Maple Utensil Holder', 'brw-utensil-holder', 41.99, 'Cylindrical maple utensil holder with kitchen tools.', 'brw-utensil-holder-maple.avif', 'A product photo of Maple Utensil Holder from Bow River Woodworks.', 2, 1),
(18, 'Two-tone Knife Rack', 'brw-knife-rack', 65.99, 'Magnetic wall-mounted knife rack made from two-tone laminated wood.', 'brw-knife-rack-twotone.avif', 'A product photo of Two-tone Knife Rack from Bow River Woodworks.', 2, 0),
(19, 'Lidded Salt Cellar', 'brw-saltcellar', 34.99, 'Small lidded wood salt cellar for stovetop or table use.', 'brw-saltcellar-maple.avif', 'A product photo of Lidded Salt Cellar from Bow River Woodworks.', 2, 0),
(20, 'Linen Apron', 'hl-apron', 48.00, 'Full-length linen apron with cross-back straps.', 'hl-apron-natural.avif', 'A product photo of Linen Apron from Hearthcraft Linens.', 3, 0),
(21, 'Linen Table Runner', 'hl-runner', 38.00, 'Soft linen table runner for everyday or special occasions.', 'hl-runner-natural.avif', 'A product photo of Linen Table Runner from Hearthcraft Linens.', 3, 0),
(22, 'Quilted Oven Mitts (Pair)', 'hl-ovenmitts', 32.00, 'Pair of quilted linen oven mitts with hanging loop.', 'hl-ovenmitts-sage.avif', 'A product photo of Quilted Oven Mitts (Pair) from Hearthcraft Linens.', 3, 1),
(23, 'Quilted Potholder', 'hl-potholder', 16.00, 'Square quilted potholder with loop for hanging.', 'hl-potholder-blush.avif', 'A product photo of Quilted Potholder from Hearthcraft Linens.', 3, 0),
(24, 'Linen Placemats (Set of 4)', 'hl-placemats', 36.00, 'Set of four rectangular linen placemats in natural tone.', 'hl-placemats-natural.avif', 'A product photo of Linen Placemats (Set of 4) from Hearthcraft Linens.', 3, 0),
(25, 'Leather Belt', 'tlw-belt', 68.00, 'Full-grain leather belt with metal buckle.', 'tlw-belt-chestnut.avif', 'A product photo of Leather Belt from Trailhead Leatherworks.', 4, 0),
(26, 'Bifold Wallet', 'tlw-wallet', 78.00, 'Classic bifold leather wallet with card and bill slots.', 'tlw-wallet-chestnut.avif', 'A product photo of Bifold Wallet from Trailhead Leatherworks.', 4, 1),
(27, 'Leather Gloves', 'tlw-gloves', 64.00, 'Lined leather gloves for cold-weather commutes.', 'tlw-gloves-chestnut.avif', 'A product photo of Leather Gloves from Trailhead Leatherworks.', 4, 0),
(28, 'Leather Tote Bag', 'tlw-tote', 148.00, 'Tall leather tote bag with sturdy handles.', 'tlw-tote-chestnut.avif', 'A product photo of Leather Tote Bag from Trailhead Leatherworks.', 4, 0),
(29, 'Leather Dopp Kit', 'tlw-doppkit', 110.00, 'Zippered leather dopp kit for toiletries and travel.', 'tlw-doppkit-chestnut.avif', 'A product photo of Leather Dopp Kit from Trailhead Leatherworks.', 4, 0),
(30, 'Tri-tone Leather Wrap Bracelet', 'tlw-bracelet', 24.00, 'Triple-strip leather wrap bracelet in chestnut, espresso and black.', 'tlw-bracelet.avif', 'A product photo of Tri-tone Leather Wrap Bracelet from Trailhead Leatherworks.', 4, 0),
(31, 'Soy Candle (Glass Jar)', 'sfc-candle-glass', 26.00, 'Hand-poured soy candle in a clear glass jar, in multiple scents.', 'sfc-candle-cedarsmoke.avif', 'A product photo of Soy Candle (Glass Jar) from Summit & Flame Co..', 5, 0),
(32, 'Soy Candle (Tin)', 'sfc-tincandle', 14.00, 'Travel-sized soy candle in a lidded metal tin.', 'sfc-tincandle-cedarsmoke.avif', 'A product photo of Soy Candle (Tin) from Summit & Flame Co..', 5, 0),
(33, 'Reed Diffuser', 'sfc-diffuser', 34.00, 'Glass bottle reed diffuser in Summit & Flame scents.', 'sfc-diffuser-cedarsmoke.avif', 'A product photo of Reed Diffuser from Summit & Flame Co..', 5, 1),
(34, 'Soy Wax Melts', 'sfc-waxmelts', 12.00, 'Snap-apart soy wax melts for use with a wax warmer.', 'sfc-waxmelts-cedarsmoke.avif', 'A product photo of Soy Wax Melts from Summit & Flame Co..', 5, 0),
(35, 'Room Spray', 'sfc-roomspray', 18.00, 'Scented room and linen spray in Summit & Flame fragrances.', 'sfc-roomspray-cedarsmoke.avif', 'A product photo of Room Spray from Summit & Flame Co..', 5, 0),
(36, 'Embroidered Hoop Art', 'tt-hoop', 42.00, 'Woodland-inspired hand embroidery hoop art in assorted motifs.', 'tt-hoop-wildflower.avif', 'A product photo of Embroidered Hoop Art from Thimble & Thicket.', 6, 0),
(37, 'Embroidered Patch', 'tt-patch', 10.00, 'Sew-on embroidered patches with woodland-inspired motifs.', 'tt-patch-pinecone.avif', 'A product photo of Embroidered Patch from Thimble & Thicket.', 6, 0),
(38, 'Embroidered Tote Bag', 'tt-totebag', 28.00, 'Natural canvas tote bag with delicate wildflower embroidery.', 'tt-totebag.avif', 'A product photo of Embroidered Tote Bag from Thimble & Thicket.', 6, 1),
(39, 'Embroidered Wall Banner', 'tt-banner', 32.00, 'Small linen pennant banner with stitched botanical motif.', 'tt-banner.avif', 'A product photo of Embroidered Wall Banner from Thimble & Thicket.', 6, 0),
(40, 'Handcrafted Soap Bar', 'wbb-soap', 10.99, 'Small-batch cold process soap bars scented with botanical blends.', 'wbb-soap-wildroseoat.avif', 'A product photo of Handcrafted Soap Bar from Wildflower Bath & Body.', 7, 1),
(41, 'Botanical Bath Soak', 'wbb-bath', 16.99, 'Mineral-rich bath soaks infused with botanicals and essential oils.', 'wbb-bath-wildrose.avif', 'A product photo of Botanical Bath Soak from Wildflower Bath & Body.', 7, 0),
(42, 'Botanical Sachet', 'wbb-sachet', 12.99, 'Dried botanical sachets for drawers, closets, or bedside tables.', 'wbb-sachet-lavender.avif', 'A product photo of Botanical Sachet from Wildflower Bath & Body.', 7, 0),
(43, 'Wildrose Honey Lip Balm', 'wbb-lipbalm', 6.99, 'Moisturizing lip balm made with natural oils, beeswax and wildflower honey.', 'wbb-lipbalm.avif', 'A product photo of Wildrose Honey Lip Balm from Wildflower Bath & Body.', 7, 0),
(44, 'Whipped Body Butter - Rosewood Vanilla', 'wbb-bodybutter', 22.99, 'Rich whipped body butter with shea butter and a soft rosewood vanilla scent.', 'wbb-bodybutter.avif', 'A product photo of Whipped Body Butter - Rosewood Vanilla from Wildflower Bath & Body.', 7, 0),
(45, 'Pink Clay & Rosehip Facial Mask', 'wbb-facemask', 20.99, 'Gentle pink clay mask with rosehip for a soft, refreshed complexion.', 'wbb-facemask.avif', 'A product photo of Pink Clay & Rosehip Facial Mask from Wildflower Bath & Body.', 7, 0);

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `id` int NOT NULL,
  `products_id` int NOT NULL,
  `categories_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`id`, `products_id`, `categories_id`) VALUES
(1, 1, 1),
(2, 1, 7),
(3, 2, 1),
(4, 2, 7),
(5, 3, 1),
(6, 4, 1),
(7, 4, 7),
(8, 5, 1),
(9, 5, 8),
(10, 6, 1),
(11, 7, 1),
(12, 7, 7),
(13, 8, 1),
(14, 8, 7),
(15, 9, 1),
(16, 10, 1),
(17, 10, 8),
(18, 11, 2),
(19, 11, 7),
(20, 12, 2),
(21, 13, 2),
(22, 13, 7),
(23, 14, 2),
(24, 15, 2),
(25, 16, 2),
(26, 17, 2),
(27, 18, 2),
(28, 19, 2),
(29, 19, 7),
(30, 20, 3),
(31, 21, 3),
(32, 21, 7),
(33, 22, 3),
(34, 23, 3),
(35, 24, 3),
(36, 24, 7),
(37, 25, 4),
(38, 26, 4),
(39, 27, 4),
(40, 28, 4),
(41, 29, 4),
(42, 30, 4),
(43, 31, 5),
(44, 32, 5),
(45, 33, 5),
(46, 34, 5),
(47, 35, 5),
(48, 36, 3),
(49, 36, 8),
(50, 37, 3),
(51, 38, 3),
(52, 39, 3),
(53, 39, 8),
(54, 40, 6),
(55, 41, 6),
(56, 42, 6),
(57, 42, 8),
(58, 43, 6),
(59, 44, 6),
(60, 45, 6);

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `varname_id` int DEFAULT NULL,
  `varvalue_id` int DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `image_alt` varchar(300) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `product_variants`
--

INSERT INTO `product_variants` (`id`, `product_id`, `varname_id`, `varvalue_id`, `image`, `image_alt`) VALUES
(1, 1, 1, 1, 'pcc-mug-12-river.avif', 'A product photo of 12oz Mug from Prairie Clay Co. in the River colour.'),
(2, 1, 1, 2, 'pcc-mug-12-sand.avif', 'A product photo of 12oz Mug from Prairie Clay Co. in the Sand colour.'),
(3, 1, 1, 3, 'pcc-mug-12-forest.avif', 'A product photo of 12oz Mug from Prairie Clay Co. in the Forest colour.'),
(4, 1, 1, 4, 'pcc-mug-12-ember.avif', 'A product photo of 12oz Mug from Prairie Clay Co. in the Ember colour.'),
(5, 2, 1, 1, 'pcc-mug-16-river.avif', 'A product photo of 16oz Mug from Prairie Clay Co. in the River colour.'),
(6, 2, 1, 2, 'pcc-mug-16-sand.avif', 'A product photo of 16oz Mug from Prairie Clay Co. in the Sand colour.'),
(7, 2, 1, 3, 'pcc-mug-16-forest.avif', 'A product photo of 16oz Mug from Prairie Clay Co. in the Forest colour.'),
(8, 2, 1, 4, 'pcc-mug-16-ember.avif', 'A product photo of 16oz Mug from Prairie Clay Co. in the Ember colour.'),
(9, 3, 1, 4, 'pcc-tumbler-ember.avif', 'A product photo of Ceramic Tumbler from Prairie Clay Co. in the Ember colour.'),
(10, 4, 1, 1, 'pcc-bowl-cereal-river.avif', 'A product photo of Cereal Bowl from Prairie Clay Co. in the River colour.'),
(11, 4, 1, 2, 'pcc-bowl-cereal-sand.avif', 'A product photo of Cereal Bowl from Prairie Clay Co. in the Sand colour.'),
(12, 4, 1, 3, 'pcc-bowl-cereal-forest.avif', 'A product photo of Cereal Bowl from Prairie Clay Co. in the Forest colour.'),
(13, 5, 1, 1, 'pcc-planter-small-river.avif', 'A product photo of Small Planter from Prairie Clay Co. in the River colour.'),
(14, 5, 1, 2, 'pcc-planter-small-sand.avif', 'A product photo of Small Planter from Prairie Clay Co. in the Sand colour.'),
(15, 5, 1, 3, 'pcc-planter-small-forest.avif', 'A product photo of Small Planter from Prairie Clay Co. in the Forest colour.'),
(16, 6, 1, 1, 'pcc-planter-medium-river.avif', 'A product photo of Medium Planter from Prairie Clay Co. in the River colour.'),
(17, 6, 1, 2, 'pcc-planter-medium-sand.avif', 'A product photo of Medium Planter from Prairie Clay Co. in the Sand colour.'),
(18, 6, 1, 3, 'pcc-planter-medium-forest.avif', 'A product photo of Medium Planter from Prairie Clay Co. in the Forest colour.'),
(19, 7, 1, 1, 'pcc-plate-dinner-river.avif', 'A product photo of Dinner Plate from Prairie Clay Co. in the River colour.'),
(20, 7, 1, 2, 'pcc-plate-dinner-sand.avif', 'A product photo of Dinner Plate from Prairie Clay Co. in the Sand colour.'),
(21, 7, 1, 3, 'pcc-plate-dinner-forest.avif', 'A product photo of Dinner Plate from Prairie Clay Co. in the Forest colour.'),
(22, 8, 1, 1, 'pcc-platter-river.avif', 'A product photo of Ceramic Serving Platter from Prairie Clay Co. in the River colour.'),
(23, 8, 1, 2, 'pcc-platter-sand.avif', 'A product photo of Ceramic Serving Platter from Prairie Clay Co. in the Sand colour.'),
(24, 8, 1, 3, 'pcc-platter-forest.avif', 'A product photo of Ceramic Serving Platter from Prairie Clay Co. in the Forest colour.'),
(25, 9, 1, 5, 'pcc-pourover-ash.avif', 'A product photo of Pour-over Coffee Cone from Prairie Clay Co. in the Ash colour.'),
(26, 10, 1, 6, 'pcc-vase-tall-terracotta.avif', 'A product photo of Tall Vase from Prairie Clay Co. in the Terracotta colour.'),
(27, 11, NULL, NULL, 'brw-board-maple.avif', 'A product photo of Maple Cutting Board from Bow River Woodworks.'),
(28, 12, NULL, NULL, 'brw-tray-handles-walnut.avif', 'A product photo of Walnut Serving Tray with Gold Handles from Bow River Woodworks.'),
(29, 13, NULL, NULL, 'brw-serving-board-twotone.avif', 'A product photo of Two-tone Serving Board from Bow River Woodworks.'),
(30, 14, NULL, NULL, 'brw-cheese-board-walnut.avif', 'A product photo of Walnut Cheese Board from Bow River Woodworks.'),
(31, 15, NULL, NULL, 'brw-rolling-pin.avif', 'A product photo of Rolling Pin from Bow River Woodworks.'),
(32, 16, NULL, NULL, 'brw-coasters-set.avif', 'A product photo of Wood Coaster Set (4) from Bow River Woodworks.'),
(33, 17, NULL, NULL, 'brw-utensil-holder-maple.avif', 'A product photo of Maple Utensil Holder from Bow River Woodworks.'),
(34, 18, NULL, NULL, 'brw-knife-rack-twotone.avif', 'A product photo of Two-tone Knife Rack from Bow River Woodworks.'),
(35, 19, 1, 7, 'brw-saltcellar-maple.avif', 'A product photo of Lidded Salt Cellar from Bow River Woodworks in the Maple colour.'),
(36, 19, 1, 8, 'brw-saltcellar-walnut.avif', 'A product photo of Lidded Salt Cellar from Bow River Woodworks in the Walnut colour.'),
(37, 20, 1, 9, 'hl-apron-natural.avif', 'A product photo of Linen Apron from Hearthcraft Linens in the Natural colour.'),
(38, 20, 1, 10, 'hl-apron-sage.avif', 'A product photo of Linen Apron from Hearthcraft Linens in the Sage colour.'),
(39, 20, 1, 11, 'hl-apron-charcoal.avif', 'A product photo of Linen Apron from Hearthcraft Linens in the Charcoal colour.'),
(40, 21, 1, 9, 'hl-runner-natural.avif', 'A product photo of Linen Table Runner from Hearthcraft Linens in the Natural colour.'),
(41, 21, 1, 12, 'hl-runner-blush.avif', 'A product photo of Linen Table Runner from Hearthcraft Linens in the Blush colour.'),
(42, 21, 1, 11, 'hl-runner-charcoal.avif', 'A product photo of Linen Table Runner from Hearthcraft Linens in the Charcoal colour.'),
(43, 22, 1, 10, 'hl-ovenmitts-sage.avif', 'A product photo of Quilted Oven Mitts (Pair) from Hearthcraft Linens in the Sage colour.'),
(44, 22, 1, 9, 'hl-ovenmitts-natural.avif', 'A product photo of Quilted Oven Mitts (Pair) from Hearthcraft Linens in the Natural colour.'),
(45, 22, 1, 12, 'hl-ovenmitts-blush.avif', 'A product photo of Quilted Oven Mitts (Pair) from Hearthcraft Linens in the Blush colour.'),
(46, 23, 1, 12, 'hl-potholder-blush.avif', 'A product photo of Quilted Potholder from Hearthcraft Linens in the Blush colour.'),
(47, 23, 1, 10, 'hl-potholder-sage.avif', 'A product photo of Quilted Potholder from Hearthcraft Linens in the Sage colour.'),
(48, 23, 1, 11, 'hl-potholder-charcoal.avif', 'A product photo of Quilted Potholder from Hearthcraft Linens in the Charcoal colour.'),
(49, 24, NULL, NULL, 'hl-placemats-natural.avif', 'A product photo of Linen Placemats (Set of 4) from Hearthcraft Linens.'),
(50, 25, 1, 13, 'tlw-belt-chestnut.avif', 'A product photo of Leather Belt from Trailhead Leatherworks in the Chestnut colour.'),
(51, 25, 1, 14, 'tlw-belt-espresso.avif', 'A product photo of Leather Belt from Trailhead Leatherworks in the Espresso colour.'),
(52, 25, 1, 15, 'tlw-belt-black.avif', 'A product photo of Leather Belt from Trailhead Leatherworks in the Black colour.'),
(53, 26, 1, 13, 'tlw-wallet-chestnut.avif', 'A product photo of Bifold Wallet from Trailhead Leatherworks in the Chestnut colour.'),
(54, 26, 1, 14, 'tlw-wallet-espresso.avif', 'A product photo of Bifold Wallet from Trailhead Leatherworks in the Espresso colour.'),
(55, 26, 1, 15, 'tlw-wallet-black.avif', 'A product photo of Bifold Wallet from Trailhead Leatherworks in the Black colour.'),
(56, 27, 1, 13, 'tlw-gloves-chestnut.avif', 'A product photo of Leather Gloves from Trailhead Leatherworks in the Chestnut colour.'),
(57, 27, 1, 14, 'tlw-gloves-espresso.avif', 'A product photo of Leather Gloves from Trailhead Leatherworks in the Espresso colour.'),
(58, 27, 1, 15, 'tlw-gloves-black.avif', 'A product photo of Leather Gloves from Trailhead Leatherworks in the Black colour.'),
(59, 28, 1, 13, 'tlw-tote-chestnut.avif', 'A product photo of Leather Tote Bag from Trailhead Leatherworks in the Chestnut colour.'),
(60, 28, 1, 14, 'tlw-tote-espresso.avif', 'A product photo of Leather Tote Bag from Trailhead Leatherworks in the Espresso colour.'),
(61, 28, 1, 15, 'tlw-tote-black.avif', 'A product photo of Leather Tote Bag from Trailhead Leatherworks in the Black colour.'),
(62, 29, 1, 13, 'tlw-doppkit-chestnut.avif', 'A product photo of Leather Dopp Kit from Trailhead Leatherworks in the Chestnut colour.'),
(63, 30, NULL, NULL, 'tlw-bracelet.avif', 'A product photo of Tri-tone Leather Wrap Bracelet from Trailhead Leatherworks.'),
(64, 31, 2, 20, 'sfc-candle-cedarsmoke.avif', 'A product photo of Soy Candle (Glass Jar) from Summit & Flame Co. in the \'Cedarwood + Smoke\' scent.'),
(65, 31, 2, 16, 'sfc-candle-lavbergamot.avif', 'A product photo of Soy Candle (Glass Jar) from Summit & Flame Co. in the \'Lavender + Bergamot\' scent.'),
(66, 31, 2, 17, 'sfc-candle-vanillabirch.avif', 'A product photo of Soy Candle (Glass Jar) from Summit & Flame Co. in the \'Vanilla + Birch\' scent.'),
(67, 31, 2, 18, 'sfc-candle-citrussage.avif', 'A product photo of Soy Candle (Glass Jar) from Summit & Flame Co. in the \'Citrus + Sage\' scent.'),
(68, 31, 2, 19, 'sfc-candle-evergreenember.avif', 'A product photo of Soy Candle (Glass Jar) from Summit & Flame Co. in the \'Evergreen + Ember\' scent.'),
(69, 32, 2, 20, 'sfc-tincandle-cedarsmoke.avif', 'A product photo of Soy Candle (Tin) from Summit & Flame Co. in the \'Cedarwood + Smoke\' scent.'),
(70, 32, 2, 16, 'sfc-tincandle-lavbergamot.avif', 'A product photo of Soy Candle (Tin) from Summit & Flame Co. in the \'Lavender + Bergamot\' scent.'),
(71, 32, 2, 17, 'sfc-tincandle-vanillabirch.avif', 'A product photo of Soy Candle (Tin) from Summit & Flame Co. in the \'Vanilla + Birch\' scent.'),
(72, 32, 2, 18, 'sfc-tincandle-citrussage.avif', 'A product photo of Soy Candle (Tin) from Summit & Flame Co. in the \'Citrus + Sage\' scent.'),
(73, 32, 2, 19, 'sfc-tincandle-evergreenember.avif', 'A product photo of Soy Candle (Tin) from Summit & Flame Co. in the \'Evergreen + Ember\' scent.'),
(74, 33, 2, 20, 'sfc-diffuser-cedarsmoke.avif', 'A product photo of Reed Diffuser from Summit & Flame Co. in the \'Cedarwood + Smoke\' scent.'),
(75, 33, 2, 16, 'sfc-diffuser-lavbergamot.avif', 'A product photo of Reed Diffuser from Summit & Flame Co. in the \'Lavender + Bergamot\' scent.'),
(76, 33, 2, 17, 'sfc-diffuser-vanillabirch.avif', 'A product photo of Reed Diffuser from Summit & Flame Co. in the \'Vanilla + Birch\' scent.'),
(77, 33, 2, 18, 'sfc-diffuser-citrussage.avif', 'A product photo of Reed Diffuser from Summit & Flame Co. in the \'Citrus + Sage\' scent.'),
(78, 33, 2, 19, 'sfc-diffuser-evergreenember.avif', 'A product photo of Reed Diffuser from Summit & Flame Co. in the \'Evergreen + Ember\' scent.'),
(79, 34, 2, 20, 'sfc-waxmelts-cedarsmoke.avif', 'A product photo of Soy Wax Melts from Summit & Flame Co. in the \'Cedarwood + Smoke\' scent.'),
(80, 34, 2, 16, 'sfc-waxmelts-lavbergamot.avif', 'A product photo of Soy Wax Melts from Summit & Flame Co. in the \'Lavender + Bergamot\' scent.'),
(81, 34, 2, 17, 'sfc-waxmelts-vanillabirch.avif', 'A product photo of Soy Wax Melts from Summit & Flame Co. in the \'Vanilla + Birch\' scent.'),
(82, 34, 2, 18, 'sfc-waxmelts-citrussage.avif', 'A product photo of Soy Wax Melts from Summit & Flame Co. in the \'Citrus + Sage\' scent.'),
(83, 34, 2, 19, 'sfc-waxmelts-evergreenember.avif', 'A product photo of Soy Wax Melts from Summit & Flame Co. in the \'Evergreen + Ember\' scent.'),
(84, 35, 2, 20, 'sfc-roomspray-cedarsmoke.avif', 'A product photo of Room Spray from Summit & Flame Co. in the \'Cedarwood + Smoke\' scent.'),
(85, 35, 2, 16, 'sfc-roomspray-lavbergamot.avif', 'A product photo of Room Spray from Summit & Flame Co. in the \'Lavender + Bergamot\' scent.'),
(86, 35, 2, 17, 'sfc-roomspray-vanillabirch.avif', 'A product photo of Room Spray from Summit & Flame Co. in the \'Vanilla + Birch\' scent.'),
(87, 35, 2, 18, 'sfc-roomspray-citrussage.avif', 'A product photo of Room Spray from Summit & Flame Co. in the \'Citrus + Sage\' scent.'),
(88, 35, 2, 19, 'sfc-roomspray-evergreenember.avif', 'A product photo of Room Spray from Summit & Flame Co. in the \'Evergreen + Ember\' scent.'),
(89, 36, 3, 21, 'tt-hoop-wildflower.avif', 'A product photo of Embroidered Hoop Art from Thimble & Thicket featuring the \'Wildflower Bloom\' motif.'),
(90, 36, 3, 22, 'tt-hoop-mountain.avif', 'A product photo of Embroidered Hoop Art from Thimble & Thicket featuring the \'Mountain Silhouette\' motif.'),
(91, 36, 3, 23, 'tt-hoop-leaf.avif', 'A product photo of Embroidered Hoop Art from Thimble & Thicket featuring the \'Leaf & Branch\' motif.'),
(92, 37, 3, 24, 'tt-patch-pinecone.avif', 'A product photo of Embroidered Patch from Thimble & Thicket featuring the \'Pinecone Emblem\' motif.'),
(93, 37, 3, 25, 'tt-patch-wildflower.avif', 'A product photo of Embroidered Patch from Thimble & Thicket featuring the \'Wildflower Emblem\' motif.'),
(94, 38, NULL, NULL, 'tt-totebag.avif', 'A product photo of Embroidered Tote Bag from Thimble & Thicket.'),
(95, 39, NULL, NULL, 'tt-banner.avif', 'A product photo of Embroidered Wall Banner from Thimble & Thicket.'),
(96, 40, 2, 26, 'wbb-soap-wildroseoat.avif', 'A product photo of Handcrafted Soap Bar from Wildflower Bath & Body in the \'Wildrose + Oat\' scent.'),
(97, 40, 2, 27, 'wbb-soap-rosemarymint.avif', 'A product photo of Handcrafted Soap Bar from Wildflower Bath & Body in the \'Rosemary Mint\' scent.'),
(98, 40, 2, 28, 'wbb-soap-honeylav.avif', 'A product photo of Handcrafted Soap Bar from Wildflower Bath & Body in the \'Honey Lavender\' scent.'),
(99, 40, 2, 29, 'wbb-soap-bergaclay.avif', 'A product photo of Handcrafted Soap Bar from Wildflower Bath & Body in the \'Bergamot Clay\' scent.'),
(100, 40, 2, 30, 'wbb-soap-charcoal.avif', 'A product photo of Handcrafted Soap Bar from Wildflower Bath & Body in the \'Charcoal Detox\' scent.'),
(101, 41, 2, 31, 'wbb-bath-wildrose.avif', 'A product photo of Botanical Bath Soak from Wildflower Bath & Body in the \'Wildrose Petal\' scent.'),
(102, 41, 2, 32, 'wbb-bath-eucalyptus.avif', 'A product photo of Botanical Bath Soak from Wildflower Bath & Body in the \'Eucalyptus Mineral\' scent.'),
(103, 41, 2, 33, 'wbb-bath-lavender.avif', 'A product photo of Botanical Bath Soak from Wildflower Bath & Body in the \'Lavender Soothing\' scent.'),
(104, 42, 2, 34, 'wbb-sachet-lavender.avif', 'A product photo of Botanical Sachet from Wildflower Bath & Body in the \'Lavender\' scent.'),
(105, 42, 2, 35, 'wbb-sachet-eucalyptus.avif', 'A product photo of Botanical Sachet from Wildflower Bath & Body in the \'Eucalyptus\' scent.'),
(106, 42, 2, 36, 'wbb-sachet-rose.avif', 'A product photo of Botanical Sachet from Wildflower Bath & Body in the \'Rose Petal\' scent.'),
(107, 43, NULL, NULL, 'wbb-lipbalm.avif', 'A product photo of Wildrose Honey Lip Balm from Wildflower Bath & Body.'),
(108, 44, NULL, NULL, 'wbb-bodybutter.avif', 'A product photo of Whipped Body Butter - Rosewood Vanilla from Wildflower Bath & Body.'),
(109, 45, NULL, NULL, 'wbb-facemask.avif', 'A product photo of Pink Clay & Rosehip Facial Mask from Wildflower Bath & Body.');

-- --------------------------------------------------------

--
-- Table structure for table `variant_name`
--

CREATE TABLE `variant_name` (
  `id` int NOT NULL,
  `name` varchar(125) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `variant_name`
--

INSERT INTO `variant_name` (`id`, `name`) VALUES
(1, 'colour'),
(2, 'scent'),
(3, 'motif');

-- --------------------------------------------------------

--
-- Table structure for table `variant_value`
--

CREATE TABLE `variant_value` (
  `id` int NOT NULL,
  `name` varchar(125) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `variant_value`
--

INSERT INTO `variant_value` (`id`, `name`) VALUES
(1, 'River'),
(2, 'Sand'),
(3, 'Forest'),
(4, 'Ember'),
(5, 'Ash'),
(6, 'Terracotta'),
(7, 'Maple'),
(8, 'Walnut'),
(9, 'Natural'),
(10, 'Sage'),
(11, 'Charcoal'),
(12, 'Blush'),
(13, 'Chesnut'),
(14, 'Espresso'),
(15, 'Black'),
(16, 'Lavender + Bergamot'),
(17, 'Vanilla + Birch'),
(18, 'Citrus + Sage'),
(19, 'Evergreen + Ember'),
(20, 'Cedarwood + Smoke'),
(21, 'Wildflower Bloom'),
(22, 'Mountain Silhouette'),
(23, 'Leaf & Branch'),
(24, 'Pinecone Emblem'),
(25, 'Wildflower Emblem'),
(26, 'Wildrose + Oat'),
(27, 'Rosemary Mint'),
(28, 'Honey Lavender'),
(29, 'Bergamot Clay'),
(30, 'Charcoal Detox'),
(31, 'Wildrose Petal'),
(32, 'Eucalyptus Mineral'),
(33, 'Lavender Soothing'),
(34, 'Lavender'),
(35, 'Eucalyptus'),
(36, 'Rose Petal');

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `id` int NOT NULL,
  `name` varchar(300) COLLATE utf8mb3_unicode_ci NOT NULL,
  `email` varchar(128) COLLATE utf8mb3_unicode_ci NOT NULL,
  `instagram` varchar(60) COLLATE utf8mb3_unicode_ci NOT NULL,
  `booth` varchar(10) COLLATE utf8mb3_unicode_ci NOT NULL,
  `bio` text COLLATE utf8mb3_unicode_ci NOT NULL,
  `logo` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `vendors`
--

INSERT INTO `vendors` (`id`, `name`, `email`, `instagram`, `booth`, `bio`, `logo`) VALUES
(1, 'Prairie Clay Co.', 'hello@prairieclayco.ca', '@prairieclayco', 'A12', 'Prairie Clay Co. is a small studio crafting wheel-thrown ceramics inspired by prairie skies, river stones, and daily rituals. Each mug, bowl, and planter is made in small batches, with subtle glaze variations that highlight the character of the clay. From morning coffee to evening tea, Prairie Clay Co. pieces are designed to be used and loved every day.', 'pcc-logo.avif'),
(2, 'Bow River Woodworks', 'info@bowriverwoodworks.ca', '@bowriverwoodworks', 'B07', 'Bow River Woodworks builds functional, heirloom-quality pieces from locally sourced hardwoods. Cutting boards, serving trays, and kitchen tools are shaped, sanded, and finished by hand, making every item slightly unique. With a focus on clean lines and food-safe finishes, their work is made to live at the heart of busy kitchens and shared meals.', 'brw-logo.avif'),
(3, 'Hearthcraft Linens', 'studio@hearthcraftlinens.ca', '@hearthcraftlinens', 'C03', 'Hearthcraft Linens creates soft, durable linen pieces for everyday home rituals—from aprons and table runners to napkins and oven mitts. Their designs lean into natural tones and gentle textures that layer easily into any kitchen or dining space. Each piece is sewn in small batches with an emphasis on longevity, comfort, and quiet, cozy moments at home.', 'hl-logo.avif'),
(4, 'Trailhead Leatherworks', 'contact@trailheadleatherworks.ca', '@trailheadleatherworks', 'D09', 'Trailhead Leatherworks crafts rugged, trail-ready goods that age beautifully with use. Belts, wallets, gloves, and bags are cut and stitched from full-grain leather, developing a rich patina over time. Inspired by worn-in boots, forest trails, and weekend road trips, each piece is built to be both practical and storied.', 'tlw-logo.avif'),
(5, 'Summit & Flame Co.', 'hello@summitandflame.ca', '@summitandflame', 'E14', 'Summit & Flame Co. blends fragrance inspired by alpine air, campfires, and cabin evenings. Their candles, reed diffusers, wax melts, and room sprays are poured in small batches using soy wax and carefully curated scent blends. Each product is meant to capture a mood—whether that’s a smoky cedar evening, a bright citrus morning, or a quiet lavender night in.', 'sfc-logo.avif'),
(6, 'Thimble & Thicket', 'hello@thimbleandthicket.ca', '@thimbleandthicket', 'F05', 'Thimble & Thicket stitches woodland-inspired designs into everyday textiles and accessories. Their hoop art, patches, totes, and banners feature motifs like wildflowers, pinecones, and mountain silhouettes. Each piece is embroidered in small runs, bringing a touch of storybook forest charm to jackets, bags, walls, and cozy corners at home.', 'tt-logo.avif'),
(7, 'Wildflower Bath & Body', 'care@wildflowerbathbody.ca', '@wildflowerbathbody', 'G02', 'Wildflower Bath & Body makes gentle, botanically inspired skincare in small batches. Their soap bars, bath soaks, lip balms, body butters, and masks are crafted with plant oils, clays, and herbal infusions. Scents are soft and layered—think wildrose, honey, rosemary, and lavender—designed to turn simple routines into quiet moments of care.', 'wbb-logo.avif');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders_products`
--
ALTER TABLE `orders_products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`,`product_id`),
  ADD KEY `variant_id` (`variant_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_products_vendor_id` (`vendor_id`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`products_id`,`categories_id`),
  ADD KEY `fk_product_categories_categories_id` (`categories_id`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_product_variants_product_id` (`product_id`),
  ADD KEY `fk_product_variants_varname_id` (`varname_id`),
  ADD KEY `fk_product_variants_varvalue_id` (`varvalue_id`);

--
-- Indexes for table `variant_name`
--
ALTER TABLE `variant_name`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `variant_value`
--
ALTER TABLE `variant_value`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `orders_products`
--
ALTER TABLE `orders_products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=110;

--
-- AUTO_INCREMENT for table `variant_name`
--
ALTER TABLE `variant_name`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `variant_value`
--
ALTER TABLE `variant_value`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_vendor_id` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`);

--
-- Constraints for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD CONSTRAINT `fk_product_categories_categories_id` FOREIGN KEY (`categories_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `fk_product_categories_products_id` FOREIGN KEY (`products_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `fk_product_variants_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `fk_product_variants_varname_id` FOREIGN KEY (`varname_id`) REFERENCES `variant_name` (`id`),
  ADD CONSTRAINT `fk_product_variants_varvalue_id` FOREIGN KEY (`varvalue_id`) REFERENCES `variant_value` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
