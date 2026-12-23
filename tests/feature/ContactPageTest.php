<?php

use CodeIgniter\Test\CIUnitTestCase;
use CodeIgniter\Test\FeatureTestTrait;

/**
 * @internal
 */
final class ContactPageTest extends CIUnitTestCase
{
    use FeatureTestTrait;

    public function testContactPageRendersRequiredContactFields(): void
    {
        $result = $this->get('/contact');

        $result->assertStatus(200);
        $result->assertSee('Contact Me');
        $result->assertSee('name="name" class="input" type="text" placeholder="Your name" required', false);
        $result->assertSee('name="email" class="input" type="email" placeholder="you@example.com" required', false);
        $result->assertSee('name="subject" class="input" type="text" placeholder="How can I help?" required', false);
        $result->assertSee('name="message" class="textarea" rows="5" placeholder="Tell me about your project..." required', false);
    }
}
